# Rails Background Jobs: Sidekiq, Redis, Fetching, Exceptions and Retries

> Updated study notes based on the existing Rails background-jobs notes.
> The emphasis is on the internal lifecycle: how Sidekiq fetches a job,
> how execution is tracked, what happens on exceptions, and how retries
> move through Redis.

## 1. Mental model

A background job has two separate phases:

1.  **Enqueueing:** the Rails process serializes a job and pushes it to
    Redis.
2.  **Execution:** a separate Sidekiq server process fetches the job,
    runs it, and either completes it or handles its failure.

``` text
Rails/Puma process
    |
    | perform_later / perform_async
    v
Sidekiq client
    |
    | serialize job payload as JSON
    v
Redis queue
    |
    | Sidekiq server fetches job
    v
Worker thread
    |
    | middleware -> perform -> middleware
    v
Success OR exception
    |                 |
    v                 v
Complete         Retry handling
                      |
                      v
                Redis retry set
                      |
                due time reached
                      |
                      v
                queue again
                      |
              retries exhausted
                      |
                      v
                  Dead set
```

**Important:** Redis stores the queued job data. Sidekiq server
processes execute the Ruby code. Redis does not execute Ruby methods.

## 2. The components involved

  -----------------------------------------------------------------------
  Component                           Responsibility
  ----------------------------------- -----------------------------------
  Rails controller/service            Decides that work should be done
                                      asynchronously

  Active Job or native Sidekiq API    Provides the enqueueing interface

  Sidekiq client                      Builds and serializes the job
                                      payload

  Redis                               Stores queues, scheduled jobs,
                                      retries, and operational state

  Sidekiq server                      Fetches jobs and manages worker
                                      execution

  Worker thread                       Runs one job at a time

  Job class                           Contains the `perform` method and
                                      business logic

  Middleware                          Wraps enqueueing and execution with
                                      cross-cutting behavior
  -----------------------------------------------------------------------

### Active Job versus native Sidekiq

``` ruby
# Rails Active Job
class WelcomeJob < ApplicationJob
  queue_as :mailers

  def perform(user_id)
    user = User.find_by(id: user_id)
    return unless user

    UserMailer.welcome(user).deliver_now
  end
end

WelcomeJob.perform_later(101)
```

``` ruby
# Native Sidekiq
class WelcomeWorker
  include Sidekiq::Job

  sidekiq_options queue: "mailers"

  def perform(user_id)
    user = User.find_by(id: user_id)
    return unless user

    UserMailer.welcome(user).deliver_now
  end
end

WelcomeWorker.perform_async(101)
```

-   `perform_later` uses the configured Active Job adapter.
-   `perform_async` uses Sidekiq's native client API.
-   `perform_now` runs the Active Job in the current process; it does
    not enqueue it.
-   `perform` is the method containing the work.
-   Configure `config.active_job.queue_adapter = :sidekiq` to use
    Sidekiq for Active Job.

Active Job is an abstraction. Sidekiq is the backend that stores and
processes the job.

## 3. Enqueueing: what happens when Rails calls `perform_async`?

Example:

``` ruby
WelcomeWorker.perform_async(101)
```

The high-level sequence is:

1.  Sidekiq creates a job payload.
2.  It adds metadata such as the job class, arguments, queue, and JID.
3.  The client middleware chain runs.
4.  The payload is JSON-serialized.
5.  The Sidekiq client sends a Redis command to push the payload into
    the queue.
6.  The client returns a JID if enqueueing succeeds.

Simplified payload for a native Sidekiq job:

``` json
{
  "class": "WelcomeWorker",
  "args": [101],
  "queue": "mailers",
  "jid": "unique-job-id",
  "retry": true
}
```

The actual payload has additional fields and can differ by Sidekiq
version and job type.

### Important details

-   A JID identifies a Sidekiq job; it is not a guarantee of
    exactly-once execution.
-   The job arguments must survive JSON serialization.
-   Prefer IDs and simple JSON-compatible values.
-   Avoid passing open connections, file handles, service objects, or
    large mutable objects.
-   A successful enqueue means the client pushed the job; it does not
    mean the job completed.
-   If Redis is unavailable, the enqueue operation can raise an error.
    Do not assume the job was queued.

### Inspecting the returned JID

``` ruby
jid = WelcomeWorker.perform_async(101)
Rails.logger.info("Enqueued WelcomeWorker jid=#{jid}")
```

For Active Job, the Active Job ID and Sidekiq JID are different
identifiers. The Sidekiq provider ID can be read from the enqueued job
object:

``` ruby
job = WelcomeJob.perform_later(101)
job_id = job.job_id
sidekiq_jid = job.provider_job_id
```

## 4. How Sidekiq picks a job from Redis

This is the central internal flow.

### 4.1 Sidekiq server startup

When this command starts:

``` bash
bundle exec sidekiq -C config/sidekiq.yml
```

Sidekiq broadly does the following:

1.  Boots the Ruby process.
2.  Loads the Rails application when Rails integration is present.
3.  Loads Sidekiq configuration.
4.  Connects to Redis.
5.  Registers server middleware and lifecycle hooks.
6.  Creates the configured worker thread pool.
7.  Starts the fetcher and job processor infrastructure.
8.  Begins fetching jobs from the configured queues.

The Sidekiq server is a separate process from Puma. Restarting Puma does
not automatically restart a separately managed Sidekiq process.

### 4.2 Queue configuration

Example:

``` yaml
:concurrency: 5
:queues:
  - critical
  - default
  - mailers
  - low
```

This tells the Sidekiq process:

-   Create a worker pool with concurrency five.
-   Watch the listed queues.
-   Use the configured queue-fetch strategy to select work.

The worker does not search every Rails class looking for jobs. The
payload already identifies the class and arguments.

### 4.3 Fetching with the default BasicFetch strategy

Sidekiq's default open-source fetch strategy is commonly referred to as
`BasicFetch`.

At a high level:

1.  Sidekiq builds the list of Redis queue keys it is configured to
    watch.
2.  A fetcher asks Redis for a job from one of those queues.
3.  Redis returns a job payload.
4.  The fetch operation removes that job from the pending queue.
5.  Sidekiq hands the payload to its processor.
6.  A worker thread executes it.

The core Redis list operation used by BasicFetch is `BRPOP`.

`BRPOP` means **blocking right pop**:

-   `RPOP` removes and returns an item from the right side of a Redis
    list.
-   `BRPOP` does the same, but blocks while the list is empty, up to the
    specified timeout.
-   Sidekiq can wait for work instead of repeatedly making rapid
    empty-list requests.

Conceptual Redis example:

``` text
Before fetch:

queue:mailers = [J1, J2, J3]

BRPOP queue:mailers

Redis returns J3 and removes it:

queue:mailers = [J1, J2]
```

This is a conceptual illustration of list behavior. The actual ordering
depends on how jobs are pushed and which end is popped.

**Key point:** Under BasicFetch, the job is removed from the Redis queue
when fetched. It is no longer a pending queue item while its worker
thread executes it.

### 4.4 Does Sidekiq continuously poll Redis?

Do not describe Sidekiq as a tight loop that repeatedly sends `LLEN` or
`LRANGE` requests.

With BasicFetch, Sidekiq uses Redis blocking fetch behavior (`BRPOP`).
The fetcher waits for work and returns when a job becomes available or
the blocking timeout expires.

This is why the phrase "Sidekiq polls Redis" is an oversimplification. A
more accurate interview answer is:

> Sidekiq's fetcher waits on the configured Redis queues using its fetch
> strategy. With the default BasicFetch strategy, it uses Redis blocking
> pop operations to obtain a job. The fetched payload is then passed to
> the processor and a worker thread.

### 4.5 How does it choose between multiple queues?

Example strict-priority configuration:

``` yaml
:queues:
  - critical
  - default
  - low
```

With strict priority fetching, Sidekiq checks queues in configured
order. A continuously busy `critical` queue can delay `default` and
`low`.

Weighted configuration:

``` yaml
:queues:
  - [critical, 5]
  - [default, 3]
  - [low, 1]
```

Weights influence selection probability. They do not guarantee a fixed
sequence such as exactly five critical jobs followed by three default
jobs.

Queue selection is not the same as job completion order. Multiple
threads can execute jobs concurrently, and a later job may finish before
an earlier one.

For isolation, run separate Sidekiq processes for different workloads:

``` bash
# Process dedicated to critical jobs
bundle exec sidekiq -q critical

# Process for ordinary work
bundle exec sidekiq -q default -q mailers -q low
```

### 4.6 What happens after the job is fetched?

Once a payload is fetched:

1.  Sidekiq gives it to the processor.
2.  Server middleware wraps execution.
3.  Sidekiq resolves the job class.
4.  It creates or invokes the job instance.
5.  It passes the serialized arguments to `perform`.
6.  The job runs in a worker thread.
7.  On normal completion, the processor finishes that job.
8.  The thread becomes available for another job.

Conceptually:

``` ruby
job_class = payload["class"].constantize
job = job_class.new

job.perform(*payload["args"])
```

This is explanatory pseudocode, not Sidekiq's literal internal
implementation. Real processing includes middleware, instrumentation,
error handling, and Active Job wrapping where applicable.

### 4.7 Ten jobs and three worker threads

Assume ten jobs are waiting and concurrency is three.

``` text
Redis queue:
J1 J2 J3 J4 J5 J6 J7 J8 J9 J10

Sidekiq process: concurrency = 3

Thread 1: J1 --------> J4 --------> J7 --------> J10
Thread 2: J2 ----> J5 --------> J8
Thread 3: J3 ------------> J6 ----> J9
```

The diagram illustrates concurrent processing, not a guaranteed
assignment or completion order.

When Thread 2 finishes J2, it can fetch another available job while
Threads 1 and 3 are still busy.

Maximum simultaneous job executions for ordinary worker threads:

``` text
Total concurrency = number of Sidekiq processes
                 x concurrency per process

2 processes x 5 threads = up to 10 concurrent jobs
```

Actual throughput depends on CPU, database pool capacity, Redis, network
calls, locks, and external API limits.

### 4.8 What if no Sidekiq worker is running?

Jobs remain in Redis queues while Redis remains available and retains
its data.

``` text
Pending queue: 10
Busy jobs:      0
```

When a worker starts and watches that queue, it can fetch the pending
jobs.

A job in `mailers` will not be processed by a process that watches only
`critical` and `default`.

### 4.9 What if a worker crashes after fetching a job?

This is a critical reliability detail.

With the default BasicFetch strategy, the job has already been removed
from the Redis queue. If the Sidekiq process crashes hard while
executing it, the in-flight job can be lost. The ordinary BasicFetch
mechanism does not provide a durable acknowledgement/recovery record for
every in-flight job.

Distinguish these cases:

  -----------------------------------------------------------------------
  Situation                           Typical outcome
  ----------------------------------- -----------------------------------
  Job raises a Ruby exception         Sidekiq catches it and applies
                                      retry policy

  Sidekiq receives graceful shutdown  It stops fetching and attempts to
                                      finish active work within its
                                      shutdown timeout

  Process is forcibly killed or Ruby  In-flight BasicFetch jobs can be
  VM crashes                          lost

  Redis becomes unavailable           Fetching and enqueueing are
                                      disrupted

  Redis restarts without sufficient   Recent queue data may be lost
  persistence                         
  -----------------------------------------------------------------------

Sidekiq Pro offers stronger fetch reliability through `super_fetch`. Do
not assume standard open-source BasicFetch automatically requeues every
job lost in a hard process crash.

**Interview distinction:** A job exception is not the same as a
worker-process crash. Sidekiq's retry middleware handles exceptions it
can observe. A hard process crash may prevent that exception-handling
path from running.

## 5. The worker execution lifecycle

A simplified lifecycle:

``` text
Enqueued
   |
   v
Fetched from Redis
   |
   v
Busy / executing
   |
   +---------------------------+
   |                           |
   v                           v
Normal return              Exception raised
   |                           |
   v                           v
Processed counter         Error handling
   |                           |
   v                           v
Thread available           Retry decision
                               |
                 +-------------+-------------+
                 |             |             |
                 v             v             v
              Retry         Discard        Dead
                 |
                 v
          Retry set in Redis
                 |
           due time reached
                 |
                 v
          Enqueued again
```

Sidekiq Web's states are useful operational labels:

  State       Meaning
  ----------- ----------------------------------------------------------
  Enqueued    Waiting in a queue
  Busy        Currently executing
  Processed   Completed successfully
  Retries     Failed and scheduled for another attempt
  Scheduled   Waiting for its scheduled time
  Dead        Retries exhausted and retained for manual review
  Failed      A failure event/counter, not a permanent final job state

A job can fail once, enter retries, and later succeed. In that case it
contributes to failure statistics and eventually to processed
statistics.

## 6. Exception handling: what exactly happens?

Suppose:

``` ruby
class InvoiceJob
  include Sidekiq::Job

  def perform(invoice_id)
    invoice = Invoice.find(invoice_id)
    InvoiceGenerator.new(invoice).generate!
  end
end
```

If `generate!` raises an exception:

1.  The exception unwinds the `perform` call.
2.  It passes through the server middleware/processor execution path.
3.  Sidekiq's job retry handling sees the exception.
4.  Sidekiq records failure metadata such as exception class, message,
    and retry count.
5.  The job is scheduled for retry if retry is enabled.
6.  The exception is reported through configured logging/error handlers.
7.  The worker thread can move on to another job.

A failure in one job normally does not stop every other worker thread.

### 6.1 Do not swallow exceptions

Incorrect:

``` ruby
class InvoiceJob
  include Sidekiq::Job

  def perform(invoice_id)
    InvoiceGenerator.new(
      Invoice.find(invoice_id)
    ).generate!
  rescue StandardError => e
    Rails.logger.error(e.message)
  end
end
```

Why is this wrong?

The exception is rescued and not re-raised. Sidekiq sees a normal return
from `perform`, so its normal retry mechanism does not know the job
failed.

Correct when the failure should be retried:

``` ruby
class InvoiceJob
  include Sidekiq::Job

  def perform(invoice_id)
    invoice = Invoice.find(invoice_id)
    InvoiceGenerator.new(invoice).generate!
  rescue StandardError => e
    Rails.logger.error(
      "Invoice job failed: #{e.class}: #{e.message}"
    )

    raise
  end
end
```

Usually, the best choice is to let unexpected exceptions propagate and
let Sidekiq handle them. Add rescue blocks only when they implement a
deliberate recovery, translation, or permanent-failure policy.

### 6.2 Rescue only when you can make a decision

Example: a missing record may be a permanent condition.

``` ruby
class SendInvoiceJob
  include Sidekiq::Job

  def perform(invoice_id)
    invoice = Invoice.find_by(id: invoice_id)

    unless invoice
      Rails.logger.info("Invoice #{invoice_id} no longer exists")
      return
    end

    InvoiceMailer.ready(invoice).deliver_now
  end
end
```

Returning normally marks the job successful. Use this only if a missing
invoice genuinely means there is no work left to do.

For a temporary API timeout, let the exception reach Sidekiq or
configure a targeted retry policy.

## 7. Retryable versus non-retryable exceptions

Retries are for failures that may succeed later. They are not a
substitute for business logic.

  ---------------------------------------------------------------------------------
  Failure                                      Usually retry? Reason
  ------------------------------ ---------------------------- ---------------------
  Network timeout                                         Yes Temporary network
                                                              issue

  External API 503                                        Yes Service may recover

  Database connection timeout                         Usually Transient
                                                              infrastructure issue

  Rate limit / HTTP 429              Yes, with provider delay Respect `Retry-After`
                                                              where possible

  Invalid input                                            No Repeating the same
                                                              input will fail

  Missing required business data                   Usually no Needs correction or a
                                                              business decision

  Authentication/authorization            Usually not blindly Credentials or
  error                                                       permissions need
                                                              fixing

  Record intentionally deleted                     Usually no Work may no longer be
                                                              valid

  Programming bug                  Retry temporarily, but fix Retries do not fix a
                                                         code deterministic bug
  ---------------------------------------------------------------------------------

Do not classify exceptions only by their class name. Consider the actual
failure semantics and whether the operation is safe to repeat.

## 8. Sidekiq native retry mechanism

For a native Sidekiq job:

``` ruby
class ExternalSyncJob
  include Sidekiq::Job

  sidekiq_options retry: 5

  def perform(record_id)
    ExternalApi.sync(record_id)
  end
end
```

### Retry option meanings

``` ruby
sidekiq_options retry: true   # Use Sidekiq's configured retry policy
sidekiq_options retry: 5      # Five retries after the initial execution
sidekiq_options retry: 0      # No retries; send failure to Dead Set
sidekiq_options retry: false  # Disable retries and do not retain in Dead Set
```

Check the exact behavior against the Sidekiq version used by the
application.

**Important distinction:**

-   `retry: 0` means no retry attempts, but the failed job can go to the
    Dead Set.
-   `retry: false` means no retry and no Dead Set retention.

### 8.1 Default retry count

Sidekiq's standard default is 25 retries. That means the initial
execution plus up to 25 retry executions, if every attempt fails.

The retry delay uses exponential backoff with jitter.

The documented formula is:

``` text
delay = (retry_count ** 4) + 15
        + (random_number * (retry_count + 1))
```

The random component spreads retries so many failing jobs do not all hit
a recovering service at the same instant.

Approximate early retry delays:

    Retry number   Approximate delay
  -------------- -------------------
               1      15--25 seconds
               2      31--41 seconds
               3     96--126 seconds
               4    271--311 seconds
               5    640--690 seconds

These are illustrative ranges; use the formula and current Sidekiq
documentation for exact behavior.

### 8.2 What is exponential backoff?

Instead of retrying every second:

``` text
Attempt 1 -> fail
Attempt 2 -> 1 second later
Attempt 3 -> 1 second later
Attempt 4 -> 1 second later
```

The system increases the delay:

``` text
Attempt 1 -> fail
Attempt 2 -> wait
Attempt 3 -> wait longer
Attempt 4 -> wait much longer
```

Benefits:

-   Reduces pressure on an unhealthy service.
-   Prevents retry storms.
-   Gives infrastructure time to recover.
-   Spreads retry traffic through random jitter.

### 8.3 Where does a failed job go?

For a retryable native Sidekiq job:

``` text
Worker executes job
       |
       v
Exception raised
       |
       v
Sidekiq retry handler
       |
       v
Calculate retry time
       |
       v
Store in Redis Retry set
       |
       v
Retry scheduler sees it is due
       |
       v
Move it to its queue
       |
       v
Worker fetches it again
```

The Retry set is a sorted set organized by the time at which the job
should be retried. When due, the scheduler moves the job back into its
normal queue.

A retry is not the same as immediately putting the failed job at the
front of its original queue.

### 8.4 Configure a custom retry delay

``` ruby
class ExternalSyncJob
  include Sidekiq::Job

  sidekiq_options retry: 5

  sidekiq_retry_in do |count, exception, job|
    case exception
    when Net::OpenTimeout
      30 * (count + 1)
    when RateLimitError
      5.minutes.to_i
    else
      nil # Use Sidekiq's default backoff
    end
  end

  def perform(record_id)
    ExternalApi.sync(record_id)
  end
end
```

The third block argument is the job payload in supported Sidekiq
versions. Verify the supported signature for the version deployed.

A custom retry block can also return special values such as `:discard`
or `:kill` in supported versions. Use these deliberately; they have
different retention consequences.

## 9. Active Job retry mechanism

Active Job has its own retry declarations.

``` ruby
class ExternalSyncJob < ApplicationJob
  queue_as :default

  retry_on Net::OpenTimeout,
           wait: 30.seconds,
           attempts: 5

  discard_on ActiveJob::DeserializationError

  def perform(record_id)
    ExternalApi.sync(record_id)
  end
end
```

### 9.1 `retry_on`

`retry_on` tells Active Job to catch selected exception classes and
re-enqueue the job according to the configured wait and attempt policy.

``` ruby
retry_on Net::OpenTimeout,
         wait: 30.seconds,
         attempts: 5
```

Interpretation:

-   Catch `Net::OpenTimeout`.
-   Retry according to the configured wait.
-   Stop the Active Job retry handler after the configured number of
    executions.
-   If the exception remains unhandled after the Active Job retry policy
    is exhausted, it can bubble up to the adapter. With Sidekiq as the
    adapter, Sidekiq's retry mechanism can then handle it.

### 9.2 `discard_on`

Use `discard_on` for errors that should not be retried by Active Job.

``` ruby
class ImportJob < ApplicationJob
  discard_on ActiveJob::DeserializationError

  def perform(import_id)
    # Import logic
  end
end
```

This is useful for a job that references a record which no longer exists
and for which there is no meaningful work to retry.

### 9.3 Active Job and Sidekiq retries are separate layers

This is a frequent source of confusion.

``` text
Active Job perform
       |
       v
Exception occurs
       |
       v
Does an Active Job retry_on handler match?
       |
       +---- Yes
       |       |
       |       v
       |   Active Job re-enqueues
       |       |
       |       v
       |   Active Job attempts remain?
       |       |
       |       +-- Yes: retry through adapter
       |       |
       |       +-- No: exception may bubble out
       |
       +---- No
               |
               v
        Exception bubbles to Sidekiq
               |
               v
        Sidekiq retry policy
```

If Active Job exhausts its own retry attempts and re-raises, Sidekiq can
apply its own retry policy. This can create more total executions than
expected.

**Production recommendation:** Choose one primary retry policy for each
failure class. If combining Active Job and Sidekiq retries, calculate
the total possible executions and delays deliberately.

### 9.4 Active Job retry options

``` ruby
retry_on Net::OpenTimeout,
         wait: 30.seconds,
         attempts: 5,
         queue: :low
```

Rails supports wait strategies such as fixed durations and polynomial
backoff, depending on Rails version.

The `attempts` option refers to the Active Job execution limit, not the
Sidekiq retry count. Check the Rails version's API documentation for
exact semantics.

## 10. What happens after retries are exhausted?

For native Sidekiq retries, a job that exhausts its retry allowance is
normally moved to the Dead Set if dead retention is enabled.

``` text
Initial execution -> fail
Retry 1           -> fail
Retry 2           -> fail
Retry 3           -> fail
Retry limit reached
       |
       v
Dead Set
```

The Dead Set is a holding area for jobs that need investigation or
manual intervention.

A dead job is not automatically executed again. An operator can inspect
it and manually retry it after fixing the root cause.

### 10.1 `sidekiq_retries_exhausted`

Use this callback for job-specific handling when retries are exhausted.

``` ruby
class PaymentSyncJob
  include Sidekiq::Job

  sidekiq_options retry: 5

  sidekiq_retries_exhausted do |job, exception|
    Rails.logger.error(
      "Retries exhausted for jid=#{job['jid']} " \
      "class=#{job['class']} error=#{exception.message}"
    )

    # Example: record an operational failure.
  end

  def perform(payment_id)
    PaymentSyncService.new(payment_id).call
  end
end
```

The callback runs near the point where Sidekiq is moving the job to the
Dead Set. It is not a replacement for handling business state inside the
job.

Supported callback behavior includes returning `:discard` to avoid
retaining the job in the Dead Set. Verify callback behavior for the
deployed Sidekiq version.

### 10.2 Global death handler

A global death handler can notify monitoring systems when jobs are moved
to the Dead Set.

``` ruby
Sidekiq.configure_server do |config|
  config.death_handlers << lambda do |job, exception|
    Rails.logger.error(
      "Dead job jid=#{job['jid']} " \
      "error=#{exception.class}: #{exception.message}"
    )
  end
end
```

Use an error monitoring service for alerting and stack traces. Avoid
putting sensitive job arguments into logs or notifications.

## 11. Exception flow: end-to-end example

``` ruby
class PaymentSyncJob < ApplicationJob
  queue_as :critical

  retry_on Net::OpenTimeout,
           wait: 30.seconds,
           attempts: 3

  discard_on ActiveJob::DeserializationError

  def perform(payment_id)
    payment = Payment.find_by(id: payment_id)
    return unless payment

    PaymentProvider.sync(payment)
  end
end
```

Suppose the provider times out.

``` text
1. Rails enqueues PaymentSyncJob.
2. Sidekiq stores the payload in Redis.
3. Sidekiq fetches the payload.
4. A worker thread invokes the Active Job wrapper.
5. perform(payment_id) calls the provider.
6. Net::OpenTimeout is raised.
7. Active Job checks retry_on declarations.
8. The matching handler schedules another Active Job execution.
9. The job is enqueued again through Sidekiq.
10. A worker fetches it later.
11. It either succeeds or reaches the Active Job attempt limit.
12. An unhandled exception can then reach Sidekiq's own retry handler.
```

For this reason, do not casually configure both `retry_on attempts: 10`
and Sidekiq's default 25 retries. The total number of attempts may be
much higher than intended.

## 12. Idempotency: why retries are dangerous without it

Sidekiq provides at-least-once execution semantics. A job may run more
than once.

Example of unsafe code:

``` ruby
class WalletCreditJob
  include Sidekiq::Job

  def perform(user_id, amount)
    user = User.find(user_id)
    user.update!(balance: user.balance + amount)
  end
end
```

If the balance update succeeds but the process fails before the job is
considered complete, a retry can credit the wallet again.

### Safer design

Use a unique business operation ID, a database uniqueness constraint,
and a transaction.

``` ruby
class WalletCreditJob
  include Sidekiq::Job

  def perform(transaction_id)
    WalletTransaction.transaction do
      transaction = WalletTransaction.lock.find(transaction_id)

      return if transaction.processed?

      wallet = Wallet.lock.find(transaction.wallet_id)

      wallet.update!(
        balance: wallet.balance + transaction.amount
      )

      transaction.update!(status: "processed")
    end
  end
end
```

Add a database uniqueness constraint for the business transaction
identifier. For external payment APIs, pass a stable idempotency key
supported by the provider.

**Important:** A database transaction cannot make an external API call
and a database update one atomic operation. Use provider idempotency
keys and, where appropriate, an outbox or reconciliation workflow.

## 13. Failure handling patterns

### Pattern A: transient network error

``` ruby
class ProviderSyncJob < ApplicationJob
  retry_on Net::OpenTimeout,
           wait: :polynomially_longer,
           attempts: 5

  def perform(record_id)
    ProviderClient.new.sync(record_id)
  end
end
```

### Pattern B: permanent invalid input

``` ruby
class ImportJob < ApplicationJob
  discard_on InvalidImportFormat

  def perform(import_id)
    ImportService.new(import_id).call
  end
end
```

### Pattern C: expected business rejection

Do not use retries for a normal business outcome such as a declined
payment.

``` ruby
result = PaymentProvider.charge(payment)

if result.declined?
  payment.update!(status: "declined")
  return
end

raise ProviderUnavailable if result.temporary_failure?
```

A declined payment is a business result, not necessarily an
infrastructure exception.

### Pattern D: external rate limiting

-   Read the provider's `Retry-After` header when available.
-   Do not retry faster than the provider allows.
-   Add jitter if many jobs may be retried together.
-   Consider a rate limiter shared across worker processes.

## 14. Middleware and error handlers

Sidekiq middleware wraps job processing. It is useful for cross-cutting
concerns such as logging, metrics, tracing, and context propagation.

Conceptual server middleware:

``` ruby
class JobLoggingMiddleware
  def call(worker, job, queue)
    started_at = Process.clock_gettime(
      Process::CLOCK_MONOTONIC
    )

    yield
  ensure
    elapsed = Process.clock_gettime(
      Process::CLOCK_MONOTONIC
    ) - started_at

    Rails.logger.info(
      "job=#{job['class']} " \
      "jid=#{job['jid']} " \
      "queue=#{queue} " \
      "duration=#{elapsed.round(3)}"
    )
  end
end
```

Register server middleware using the configuration API supported by your
Sidekiq version.

A Sidekiq global error handler is different from a job's `rescue` block.
It is an observation/notification hook for server-side errors; it should
not be treated as a replacement for retry handling.

``` ruby
Sidekiq.configure_server do |config|
  config.error_handlers << lambda do |exception, context, _config|
    Rails.logger.error(
      "Sidekiq error: #{exception.class}: #{exception.message}"
    )
  end
end
```

Do not log full payloads blindly: job arguments can contain personal or
confidential data.

## 15. Fetch reliability: open-source Sidekiq and Sidekiq Pro

This distinction matters in senior-level interviews.

### BasicFetch

-   Default open-source fetch strategy.
-   Uses Redis blocking pop behavior.
-   Efficient and simple.
-   Removes the job from the pending queue when fetched.
-   A hard process crash can lose an in-flight job.

### Sidekiq Pro `super_fetch`

-   Provides stronger recovery of jobs that were fetched but not
    completed.
-   Tracks in-flight work so orphaned jobs can be recovered.
-   Is a commercial Sidekiq Pro feature.
-   Has different Redis and operational characteristics from BasicFetch.

Do not claim that Sidekiq OSS automatically guarantees recovery of every
job after a hard worker crash. Also do not confuse exception retries
with crash recovery: they are separate mechanisms.

## 16. Operational debugging

### Check queue depth and latency

``` ruby
Sidekiq::Queue.all.each do |queue|
  puts({
    name: queue.name,
    size: queue.size,
    latency: queue.latency
  })
end
```

### Check retry and dead counts

``` ruby
puts "Retries: #{Sidekiq::RetrySet.new.size}"
puts "Dead: #{Sidekiq::DeadSet.new.size}"
puts "Scheduled: #{Sidekiq::ScheduledSet.new.size}"
puts "Processes: #{Sidekiq::ProcessSet.new.size}"
```

### Inspect a retry job

``` ruby
retry_set = Sidekiq::RetrySet.new

retry_set.each do |job|
  puts({
    jid: job.jid,
    class: job.klass,
    queue: job.queue,
    retry_count: job.item["retry_count"],
    error_class: job.item["error_class"],
    error_message: job.item["error_message"]
  })
end
```

Be careful with production console output: arguments and exception
messages can contain sensitive data.

### Troubleshooting decision table

  -----------------------------------------------------------------------
  Symptom                             First investigation
  ----------------------------------- -----------------------------------
  Queue is growing                    Is processing rate lower than
                                      enqueue rate?

  Jobs remain pending                 Is a worker running and watching
                                      that queue?

  Retry set grows                     What exception is most common?

  Dead set grows                      Is the failure permanent or is a
                                      dependency unavailable?

  Duplicate side effects              Is the job idempotent?

  Jobs disappear after crash          Is BasicFetch being used? Was the
                                      process killed hard?

  Worker threads are idle             Queue mismatch, Redis latency, or
                                      worker configuration

  Database timeouts                   Pool size, query duration,
                                      connection usage

  External API errors                 Timeouts, rate limits, provider
                                      health
  -----------------------------------------------------------------------

## 17. Common interview questions and strong answers

### Q1. How does Sidekiq pick a job from Redis?

Sidekiq starts a server process, connects to Redis, loads its queue
configuration, and starts its fetcher and worker threads. With the
default BasicFetch strategy, the fetcher uses Redis `BRPOP` to block
while waiting for work. When a job is available, Redis returns and
removes the payload from the queue. Sidekiq passes it to the processor,
which runs the job through middleware and invokes `perform` in a worker
thread.

### Q2. Does Sidekiq continuously poll Redis?

Not as a tight polling loop. BasicFetch uses Redis blocking pop
(`BRPOP`), which waits for a job or a timeout. Calling it polling is an
oversimplification.

### Q3. What happens after Sidekiq fetches a job?

The job is removed from the pending queue under BasicFetch, passed to
the processor, and executed by a worker thread. If it returns normally,
processing completes. If it raises an exception, Sidekiq's error/retry
handling runs.

### Q4. What happens if a job raises an exception?

The exception propagates to Sidekiq's processor and retry subsystem
unless application code rescues it. Sidekiq records error metadata and,
when retries are enabled, schedules another attempt using backoff. Other
worker threads can continue processing other jobs.

### Q5. What happens if the Sidekiq process crashes?

A hard crash is different from a Ruby exception. With open-source
BasicFetch, an in-flight job may be lost because it has already been
removed from the queue. Sidekiq Pro's `super_fetch` offers stronger
recovery for orphaned in-flight jobs.

### Q6. What is the difference between `retry_on` and Sidekiq retry?

`retry_on` is Rails Active Job's exception-specific retry declaration.
Sidekiq retry is the backend's retry mechanism. If Active Job exhausts
its retries and re-raises, Sidekiq can then retry the Active Job
payload. Combining both without a clear policy can multiply executions.

### Q7. Why is exponential backoff used?

It reduces pressure on an unhealthy dependency and prevents many failed
jobs from retrying simultaneously. Jitter spreads retry attempts over
time.

### Q8. What is the difference between `retry: 0` and `retry: false`?

`retry: 0` disables retry attempts but retains the failed job in the
Dead Set by default. `retry: false` disables retry and Dead Set
retention.

### Q9. What is the Dead Set?

It stores jobs that exhausted their retry policy and are retained for
inspection or manual retry. It is not a queue that automatically keeps
processing the job.

### Q10. How do you prevent duplicate payment processing?

Use a stable business transaction ID, a unique database constraint, a
transaction and locking where appropriate, and the payment provider's
idempotency key. Design the job so that repeated execution does not
repeat the financial side effect.

### Q11. Should every exception be retried?

No.Â Retry transient failures such as network timeouts or temporary
service unavailability. Invalid input and expected business outcomes
should be handled through application logic, not repeated retries.

### Q12. Why should you not rescue `StandardError` and ignore it?

Because Sidekiq sees a normal method return and considers the job
successful. If the error should trigger retry, re-raise it after logging
or handling.

## 18. Hands-on exercises

1.  Enqueue ten jobs and run Sidekiq with concurrency one. Observe
    serial execution.
2.  Repeat with concurrency three. Observe overlapping execution.
3.  Stop Sidekiq before enqueueing jobs. Start it later and observe
    pending jobs being processed.
4.  Configure two queues and verify that a worker must watch the job's
    queue.
5.  Raise `Net::OpenTimeout` and inspect the Retry set.
6.  Configure `retry: 2` and observe the job reach the Dead Set after
    retries are exhausted.
7.  Set `retry: false` and compare its behavior with `retry: 0`.
8.  Add `retry_on` to an Active Job and observe Active Job retries.
9.  Combine Active Job retries with Sidekiq retries in a test
    environment and calculate the maximum executions.
10. Make a job idempotent and run it twice.
11. Test graceful shutdown with a job that takes longer than a few
    seconds.
12. In a disposable local environment, compare normal exception handling
    with a hard worker-process termination. Do not run destructive crash
    tests against production.

## 19. Quick reference

  -----------------------------------------------------------------------
  API / option                        Meaning
  ----------------------------------- -----------------------------------
  `perform`                           Executes job logic

  `perform_async`                     Enqueues a native Sidekiq job

  `perform_later`                     Enqueues through Active Job

  `perform_now`                       Executes Active Job synchronously

  `sidekiq_options retry: 5`          Configure native Sidekiq retry
                                      count

  `retry_on`                          Configure Active Job retries for
                                      selected exceptions

  `discard_on`                        Discard selected Active Job
                                      exceptions

  `sidekiq_retry_in`                  Customize native Sidekiq retry
                                      delay

  `sidekiq_retries_exhausted`         Handle a job when retries are
                                      exhausted

  `Sidekiq::Queue`                    Inspect pending queues

  `Sidekiq::RetrySet`                 Inspect retry jobs

  `Sidekiq::DeadSet`                  Inspect dead jobs

  `Sidekiq::ScheduledSet`             Inspect scheduled jobs

  `BRPOP`                             Redis blocking right-pop operation
                                      used by BasicFetch
  -----------------------------------------------------------------------

## 20. Production checklist

-   [ ] Rails is configured with the intended queue adapter.
-   [ ] Web and worker processes use the correct Redis endpoint.
-   [ ] Sidekiq watches every required queue.
-   [ ] Queue priorities and weights are intentional.
-   [ ] Job arguments are serializable and contain no secrets.
-   [ ] Jobs are idempotent.
-   [ ] Database-dependent jobs are enqueued after commit or use an
    outbox where stronger guarantees are required.
-   [ ] Retry policies distinguish transient failures from permanent
    failures.
-   [ ] Active Job and Sidekiq retry layers are not accidentally
    multiplying attempts.
-   [ ] Dead jobs and retry growth are monitored.
-   [ ] Queue latency and job duration are monitored.
-   [ ] Database connection pools account for Puma and Sidekiq
    concurrency.
-   [ ] Redis has appropriate persistence, capacity, and `noeviction`
    policy for Sidekiq workloads.
-   [ ] Sidekiq Web is protected.
-   [ ] Workers shut down gracefully.
-   [ ] The team understands the crash-recovery guarantees of its fetch
    strategy.

## 21. Official references

-   [Sidekiq Job Lifecycle](https://sidekiq.org/wiki/Job-Lifecycle)
-   [Sidekiq Error Handling](https://sidekiq.org/wiki/Error-Handling)
-   [Sidekiq Active Job](https://sidekiq.org/wiki/Active-Job)
-   [Sidekiq Best Practices](https://sidekiq.org/wiki/Best-Practices)
-   [Sidekiq Reliability](https://sidekiq.org/wiki/Reliability)
-   [Sidekiq Advanced
    Options](https://sidekiq.org/wiki/Advanced-Options)
-   [Sidekiq Job Format](https://sidekiq.org/wiki/Job-Format)

------------------------------------------------------------------------

## Final interview summary

Remember this sequence:

``` text
CLIENT:
perform_async / perform_later
    -> build payload
    -> client middleware
    -> JSON serialization
    -> Redis enqueue

SERVER:
fetcher waits on configured queues
    -> BasicFetch uses BRPOP
    -> job removed from pending queue
    -> processor receives payload
    -> server middleware
    -> worker thread invokes perform

SUCCESS:
    -> job completes
    -> thread becomes available

FAILURE:
    -> exception propagates
    -> Active Job retry handler, if configured
    -> otherwise Sidekiq retry handler
    -> retry set with backoff
    -> scheduler re-enqueues when due
    -> retry again
    -> Dead Set after retries exhausted, if retained

RELIABILITY:
    -> make jobs idempotent
    -> distinguish exceptions from hard process crashes
    -> understand BasicFetch versus Pro super_fetch
```

The three distinctions to explain clearly in an interview are:

1.  **Fetching versus execution:** Redis fetch removes the pending job;
    a worker thread then executes it.
2.  **Exception retry versus process-crash recovery:** Sidekiq retries
    exceptions it can observe. A hard crash can lose an in-flight
    BasicFetch job.
3.  **Active Job retries versus Sidekiq retries:** They are separate
    layers and can multiply the number of executions if configured
    carelessly.

