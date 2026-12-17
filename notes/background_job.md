# Rails Background Jobs

Background jobs move work out of the request-response cycle so users do not wait for slow operations. Use them for email delivery, image processing, API calls, reports, imports, notifications, retries, and scheduled work.

## Simple explanation

Think of background jobs as a story:

1. **You add a job**
   - Your application says, "Send email to Satish."
   - The job is pushed into a queue.

2. **The queue stores the job**
   - The queue is like a waiting line.
   - Jobs remain here until a worker picks them up.

3. **A worker watches the queue**
   - The worker runs in the background.
   - It repeatedly asks whether a job is available.

4. **The worker picks a job**
   - It removes or reserves a job and starts processing it.
   - For example, it picks `EmailJob`.

5. **The job executes**

   ```ruby
   EmailJob.new.perform("satish@example.com")
   ```

6. **The result is one of two outcomes**
   - **Success:** the email is sent and the worker moves to the next job.
   - **Failure:** the error is recorded and Sidekiq retries the job according to its retry rules.

7. **Retry logic runs**
   - The failed job is placed back in the retry flow.
   - The retry count increases.
   - After the retry limit, the job is marked failed or moved to the dead set.

8. **The main application remains free**
   - The user does not wait for the slow operation.
   - The web server continues serving requests while Sidekiq executes jobs separately.

**One-line flow:**

```text
Push job -> Queue -> Worker picks -> Execute -> Success or Retry
```

**Real-life analogy:**

- You are the customer placing an order.
- The queue is the order list.
- The worker is the chef.
- The job is cooking the food.

You do not need to stand in the kitchen waiting for the work to finish.

**Super-short version:**

```text
Add job -> Store in queue -> Worker picks it -> Run it -> Retry if it fails
```

## 1. Basic flow

```text
Application
  -> enqueue job
  -> queue
  -> worker
  -> perform
  -> success

Failure
  -> retry
  -> dead/review set after retries
```

Example:

```text
User registers
  -> SendWelcomeEmailJob.perform_later(user.id)
  -> job is stored in Redis
  -> Sidekiq worker executes the job
  -> welcome email is sent
```

The web process returns immediately after enqueueing. Redis queues the work; Sidekiq workers execute it.

---

## What happens when 10 jobs are available

Assume 10 `EmailJob` jobs are already in Redis and one Sidekiq process starts:

```ruby
# app/jobs/email_job.rb
class EmailJob < ApplicationJob
  queue_as :mailers

  def perform(user_id)
    user = User.find_by(id: user_id)
    return unless user

    sleep 2
    UserMailer.welcome(user).deliver_now
  end
end
```

Enqueue 10 jobs:

```ruby
10.times do |number|
  EmailJob.perform_later(number)
end
```

The result depends on Sidekiq concurrency.

### With one worker thread

If a Sidekiq process has `concurrency: 1`, each job runs one at a time:

```text
Queue before: [J1, J2, J3, J4, J5, J6, J7, J8, J9, J10]

Worker thread:
J1 -> success
J2 -> success
J3 -> success
J4 -> success
J5 -> success
J6 -> success
J7 -> success
J8 -> success
J9 -> success
J10 -> success

Queue after: empty
```

If every job takes two seconds, the approximate serial completion time is:

```text
10 jobs x 2 seconds = 20 seconds
```

Network or database delays can make the actual time longer.

### With three worker threads

If a Sidekiq process has `concurrency: 3`, it can reserve and run three jobs concurrently:

```text
Thread 1: J1 -> J4 -> J7 -> J10
Thread 2: J2 -> J5 -> J8
Thread 3: J3 -> J6 -> J9
```

The exact assignment and completion order is not guaranteed. Other jobs can finish before earlier jobs.

If every job takes two seconds and the external dependencies handle concurrent work, the approximate completion time is:

```text
10 jobs / 3 threads x 2 seconds = about 7 seconds
```

The real throughput can be lower because of:

- Database connection limits
- Redis latency
- API rate limits
- CPU usage
- Memory usage
- Thread synchronization
- Lock contention
- Disk and network latency

### Job state sequence

While one Sidekiq process is available:

1. Sidekiq reads jobs from the Redis queue.
2. The selected jobs move into the busy/working state.
3. Each worker executes `perform`.
4. Successful jobs are removed and the queue continues.
5. The queue becomes empty after all remaining jobs have been picked up.

Sidekiq does not wait for every job to finish before processing the next available job. A worker thread takes the next job as soon as it becomes free.

### If multiple worker processes run

Example:

```bash
bundle exec sidekiq -C config/sidekiq.yml
```

If there are two processes and each has three concurrent threads, there can be up to six jobs running at the same time:

```text
Total concurrency = 2 processes x 3 threads = 6 jobs
```

The maximum concurrency is the total number of worker threads, not the number of jobs or the number of queues. Increasing process count or concurrency can overload the database and external services.

### If one of the 10 jobs fails

Suppose job `J5` raises `Net::SMTPError`:

```ruby
retry_on Net::SMTPError, wait: :polynomially_longer, attempts: 5
```

Expected behavior:

```text
J1-J4 -> success
J5 -> first failure -> retry set
J6-J10 -> continue processing
J5 -> retries after backoff
J5 -> success or retry limit reached
J5 -> dead set if retries are exhausted
```

A failure in one job does not stop the other worker threads. Workers continue processing the queue.

The retry delay may cause `J5` to finish later even though it appeared earlier in the queue.

### If no worker is running

The queue retains the 10 jobs in Redis while workers are unavailable:

```text
Queue size: 10
Busy: 0
Retry set: 0
Dead set: 0
```

The jobs are not automatically lost just because the application is paused, provided Redis remains healthy and stores the queue data. Start Sidekiq to process them:

```bash
bundle exec sidekiq -q mailers
```

### If the queue contains more than 10 jobs

- Sidekiq picks jobs based on queue order and configured weights.
- Jobs that fail move to the retry set and re-enter later.
- A busy queue can grow while enqueue rate exceeds processing capacity.
- `Queue size` alone does not show the oldest job or processing latency.

Monitor queue depth and queue latency:

```ruby
rails runner 'puts Sidekiq::Queue.all.map { |q| [q.name, q.size].inspect }'
rails runner 'puts Sidekiq::ProcessSet.new.size'
rails runner 'puts Sidekiq::RetrySet.new.size'
rails runner 'puts Sidekiq::DeadSet.new.size'
```

### Verification example

With 10 jobs:

1. `redis-cli dbsize` or the queue dashboard shows the jobs.
2. Start Sidekiq and inspect the Busy section.
3. Watch successful jobs finish.
4. Confirm queue size reaches zero.
5. Inspect the Retry set if a job failed.
6. Inspect the Dead set if retries were exhausted.

---

## 2. Choose the correct adapter

| Adapter | Use case | Important limitation |
|---|---|---|
| `:async` | Small development applications | Jobs are in memory and can be lost on process exit |
| `:test` | Unit and integration tests | Jobs are not executed unless explicitly performed |
| `:sidekiq` | Production Redis-backed queues | Redis and workers must be available and durable |
| `:inline` | Testing or constrained environments | `perform_later` executes synchronously |

Configure an adapter:

```ruby
# config/application.rb
config.active_job.queue_adapter = :sidekiq

# config/environments/test.rb
config.active_job.queue_adapter = :test
```

Do not use `:async` for important production work.

---

## 3. Add Redis and Sidekiq

```ruby
# Gemfile
gem "redis"
gem "sidekiq"
```

```bash
bundle install
redis-cli ping
```

Create `config/initializers/sidekiq.rb`:

```ruby
Sidekiq.configure_server do |config|
  config.redis = {
    url: ENV.fetch("REDIS_URL", "redis://127.0.0.1:6379/0"),
    timeout: 1,
    pool_timeout: 5
  }
end

Sidekiq.configure_client do |config|
  config.redis = {
    url: ENV.fetch("REDIS_URL", "redis://127.0.0.1:6379/0"),
    timeout: 1,
    pool_timeout: 5
  }
end
```

Set `REDIS_URL` through environment variables or the deployment secret manager.

```bash
export REDIS_URL=redis://127.0.0.1:6379/0
bundle exec sidekiq
```

For production setup, continue with the Docker, persistence, monitoring, incident, and deployment sections in this guide.

---

## 4. Create an Active Job

```bash
bin/rails generate job SendWelcomeEmail
```

```ruby
# app/jobs/send_welcome_email_job.rb
class SendWelcomeEmailJob < ApplicationJob
  queue_as :mailers

  def perform(user_id)
    user = User.find_by(id: user_id)
    return unless user

    UserMailer.welcome(user).deliver_now
  end
end
```

Enqueue it:

```ruby
SendWelcomeEmailJob.perform_later(user.id)
```

For a Sidekiq-native job:

```ruby
class SendWelcomeEmailWorker
  include Sidekiq::Job

  def perform(user_id)
    user = User.find_by(id: user_id)
    return unless user

    UserMailer.welcome(user).deliver_now
  end
end

SendWelcomeEmailWorker.perform_async(user.id)
```

Prefer Active Job when application code needs framework-independent queue behavior.

---

## 5. `perform_now` and `perform_later`

| Method | Behavior | When to use |
|---|---|---|
| `perform_now` | Runs immediately in the current process | Testing or an explicitly synchronous operation |
| `perform_later` | Enqueues through the configured Active Job adapter | Normal background work |
| `perform_async` | Enqueues through Sidekiq's native API | Sidekiq-specific code |

```ruby
# Runs in the web process
SendWelcomeEmailJob.perform_now(user.id)

# Runs later in a Sidekiq worker
SendWelcomeEmailJob.perform_later(user.id)
```

`perform_later` is asynchronous only if the configured adapter is an asynchronous adapter. It is not enough to call this method; the queue adapter and worker must be configured.

---

## 6. Job arguments

Pass stable, serializable identifiers rather than full application objects.

```ruby
# Preferred
SendReportJob.perform_later(report.id)

# Avoid when possible
SendReportJob.perform_later(report)
```

Good arguments:

- Database IDs
- Strings
- Numbers
- Booleans
- Small Hash/Array values

Avoid:

- Open files
- Connections
- In-memory objects
- Large payloads
- Passwords or sensitive tokens
- Mutable objects that may change before execution

Reload application state inside `perform`:

```ruby
def perform(user_id)
  user = User.find_by(id: user_id)
  return unless user

  user.send_welcome_email
end
```

If a record is deleted before processing, handle it deliberately:

```ruby
discard_on ActiveJob::DeserializationError
```

---

## 7. Queue selection

```ruby
class CriticalJob < ApplicationJob
  queue_as :critical
end

class ReportJob < ApplicationJob
  queue_as :low
end
```

Sidekiq configuration can assign workers and weights:

```yaml
:concurrency: 10
:queues:
  - [critical, 5]
  - [mailers, 3]
  - [default, 2]
  - [low, 1]
```

Start matching workers:

```bash
bundle exec sidekiq -C config/sidekiq.yml
```

Queue weight provides preference, not a strict guarantee. Avoid putting every job in the `critical` queue.

Dynamic queue and delay:

```ruby
SendWelcomeEmailJob.set(queue: :mailers).perform_later(user.id)
SendWelcomeEmailJob.set(wait: 10.minutes).perform_later(user.id)
SendWelcomeEmailJob.set(wait_until: 1.hour.from_now).perform_later(user.id)
```

---

## 8. Retries and failure

Default Active Job behavior does not retry every exception automatically. Declare the intended behavior:

```ruby
class ImportJob < ApplicationJob
  retry_on Timeout::Error, wait: :polynomially_longer, attempts: 5
  retry_on Net::SMTPError, wait: 30.seconds, attempts: 3

  discard_on ActiveJob::DeserializationError

  def perform(import_id)
    # Import work
  end
end
```

Job lifecycle:

```text
Enqueued
  -> processing
  -> success

Processing error
  -> retry set
  -> delayed retry
  -> processing again
  -> success or exhausted
  -> dead set
```

Rules:

- Retry temporary failures.
- Use backoff.
- Set a retry limit.
- Discard jobs for permanently missing or deleted records.
- Never place permanent invalid input into an infinite retry loop.
- Inspect the error, arguments, logs, and deployment before retrying dead jobs.

Sidekiq-native retry configuration:

```ruby
class ApiJob
  include Sidekiq::Job

  sidekiq_retry_in do |count, exception|
    30 * (count + 1)
  end

  def perform(resource_id)
    # API work
  end
end
```

---

## 9. Idempotency

At-least-once delivery means the same job can execute more than once. The job must produce the same end result when repeated.

Example:

```ruby
class SendInvoiceJob < ApplicationJob
  def perform(invoice_id)
    invoice = Invoice.find_by(id: invoice_id)
    return unless invoice

    invoice.with_lock do
      return if invoice.invoice_sent_at

      InvoiceMailer.sent(invoice).deliver_now
      invoice.update!(invoice_sent_at: Time.current)
    end
  end
end
```

For external services, use an idempotency key:

```ruby
payment_provider.charge(
  amount: invoice.amount,
  idempotency_key: "invoice-#{invoice.id}"
)
```

Every job should be safe if:

- It is delivered twice.
- A worker crashes after a side effect.
- A retry occurs after partial success.
- The record no longer exists.

---

## 10. Enqueue after commit

Enqueue only after database changes are committed:

```ruby
class Order < ApplicationRecord
  after_create_commit :enqueue_confirmation

  private

  def enqueue_confirmation
    SendOrderConfirmationJob.perform_later(id)
  end
end
```

Do not enqueue inside code that can later roll back a transaction:

```ruby
# Risky
Order.transaction do
  order.save!
  SendOrderConfirmationJob.perform_later(order.id)
  raise ActiveRecord::Rollback
end
```

The rollback would cancel the order while the confirmation job may already have been queued.

Rails 7.2+ may provide `after_all_transactions_commit` depending on the application version.

---

## 11. Thread versus queue versus Sidekiq

Ruby threads are useful for concurrent work inside one process, but they are not durable background queues.

| Approach | Survives process restart | Uses Redis | Distributed across processes | Durable retry |
|---|---|---:|---:|---:|
| `Thread.new` | No | No | No | No |
| In-memory `Queue` | No | No | No | No |
| Sidekiq | Yes, with Redis durability | Yes | Yes | Yes |

A Ruby `Queue` can demonstrate worker mechanics:

```ruby
require "thread"

queue = Queue.new

worker = Thread.new do
  loop do
    job = queue.pop
    puts "Processing: #{job}"
  end
end

queue << "Send email"
queue << "Generate report"
sleep 1
```

Do not use this pattern for important work in a web server. Use Redis and Sidekiq or another durable queue.

---

## 12. Local operation

Start Redis:

```bash
redis-cli ping
```

Start Sidekiq:

```bash
RAILS_ENV=development bundle exec sidekiq
```

Start Rails:

```bash
bin/rails server
```

Enqueue a test job:

```ruby
bin/rails runner 'SendWelcomeEmailJob.perform_later(1)'
```

Verify:

1. Redis returns `PONG`.
2. The Sidekiq process is running.
3. The queue contains or processes the job.
4. The job logs success.
5. Queue depth returns to normal.
6. There are no unexpected retry or dead-set entries.

---

## 13. Sidekiq Web

Mount Sidekiq Web behind authentication:

```ruby
# config/routes.rb
require "sidekiq/web"

authenticate :admin_user, ->(user) { user.admin? } do
  mount Sidekiq::Web => "/sidekiq"
end
```

Sidekiq Web can expose job arguments and allows retry, deletion, and queue operations. Never expose it without authentication and HTTPS.

Useful dashboards:

- Queues
- Busy workers
- Retries
- Scheduled jobs
- Dead jobs
- Process state
- Failure history

---

## 14. Troubleshooting

| Symptom | Likely cause | Fix |
|---|---|---|
| Redis connection refused | Redis is stopped, host or port is wrong | Start Redis and verify `REDIS_URL` |
| `NOAUTH`/wrong password | Missing or incorrect Redis credential | Set the correct secret and rotate exposed credentials |
| TLS error | Wrong protocol or certificate trust | Use `rediss://` and valid CA/certificate configuration |
| Jobs remain queued | Sidekiq is stopped or does not watch the queue | Start workers and include all required queue names |
| Queue latency grows | Worker, DB, Redis, or external-service bottleneck | Measure the slowest dependency before scaling concurrency |
| Retry set grows | Temporary failure or recurring dependency issue | Fix the dependency and retry policy |
| Dead set grows | Permanent data/configuration/code issue | Fix the root cause and review/retry safely |
| `DeserializationError` | Record deleted or model unavailable | Pass IDs, handle missing records, and redeploy matching code |
| `NameError` | Job constant missing or deployment mismatch | Run `bin/rails zeitwerk:check` and redeploy matching web/worker code |
| Duplicate side effects | Job delivered more than once | Make the job idempotent and enqueue after commit |
| Redis out of memory | Queue growth or cache eviction configuration | Scale Redis, isolate cache/queues, and remove abandoned state safely |
| Worker exits/restarts | OOM, long jobs, Redis loss, or shutdown timeout | Reduce concurrency and inspect process/resource logs |
| Scheduled jobs do not run | Scheduler/clock/queue issue | Verify Sidekiq is running, clocks are synchronized, and the queue is watched |

Use these commands:

```bash
redis-cli ping
redis-cli info memory
redis-cli latency doctor
redis-cli slowlog get 20
ps aux | grep '[s]idekiq'
bin/rails zeitwerk:check
```

---

## 15. Testing

```ruby
# spec/rails_helper.rb
ActiveJob::Base.queue_adapter = :test
```

```ruby
RSpec.describe SendWelcomeEmailJob do
  include ActiveJob::TestHelper

  before { clear_enqueued_jobs }

  it "enqueues the job" do
    expect {
      SendWelcomeEmailJob.perform_later(123)
    }.to have_enqueued_job(SendWelcomeEmailJob).with(123)
  end
end
```

Test the real `perform` behavior separately:

```ruby
RSpec.describe SendInvoiceJob do
  include ActiveJob::TestHelper

  it "does not send the invoice twice" do
    invoice = create(:invoice)

    perform_enqueued_jobs do
      SendInvoiceJob.perform_later(invoice.id)
      SendInvoiceJob.perform_later(invoice.id)
    end

    expect(invoice.reload.invoice_sent_at).to be_present
  end
end
```

Verify enqueue-after-commit behavior and idempotency; do not test only whether a job was added to a queue.

---

## 16. Production checklist

- Redis is private, authenticated, TLS-enabled where required, persistent, and monitored.
- Web and worker processes use the same `REDIS_URL`.
- Sidekiq workers are running and watch every required queue.
- Jobs use stable IDs and serializable arguments.
- Jobs are idempotent.
- Enqueue happens after commit.
- Temporary failures retry with backoff and limits.
- Permanent failures are discarded or moved to a reviewed dead set.
- Queue depth and queue latency have alerts.
- Redis memory, evictions, and connectivity have alerts.
- Worker restarts and resource usage are monitored.
- Graceful shutdown allows active jobs to finish.
- Sidekiq Web requires authentication.
- Web and worker deployments use matching application code.
- Redis and Redis-restoration procedures are tested.

---

## 17. Quick command reference

```bash
# Redis
redis-cli ping
redis-cli info memory
redis-cli info persistence
redis-cli dbsize
redis-cli --bigkeys
redis-cli latency doctor

# Rails and Sidekiq
bin/rails server
bin/rails console
bin/rails zeitwerk:check
bundle exec sidekiq
bundle exec sidekiq -C config/sidekiq.yml
bundle exec sidekiq -q critical -q mailers -q default

# Rails queue verification
bin/rails runner 'puts ENV.fetch("REDIS_URL")'
bin/rails runner 'puts Sidekiq::Queue.all.map { |q| [q.name, q.size] }.inspect'
bin/rails runner 'puts Sidekiq::RetrySet.new.size'
bin/rails runner 'puts Sidekiq::DeadSet.new.size'
```

Do not run `FLUSHDB` or `FLUSHALL` outside an isolated test environment. They delete Redis keys.

---

## 18. Docker setup

Example `docker-compose.yml`:

```yaml
services:
  redis:
    image: redis:7
    command: redis-server --appendonly yes
    ports:
      - "6379:6379"
    volumes:
      - redis_data:/data
    healthcheck:
      test: ["CMD", "redis-cli", "ping"]
      interval: 5s
      timeout: 3s
      retries: 10

  web:
    build: .
    command: bin/rails server -b 0.0.0.0
    environment:
      REDIS_URL: redis://redis:6379/0
    depends_on:
      redis:
        condition: service_healthy

  worker:
    build: .
    command: bundle exec sidekiq -C config/sidekiq.yml
    environment:
      REDIS_URL: redis://redis:6379/0
    depends_on:
      redis:
        condition: service_healthy

volumes:
  redis_data:
```

Run and inspect the stack:

```bash
docker compose up --build
docker compose logs -f worker
docker compose ps
docker compose exec redis redis-cli ping
```

For Kubernetes or managed containers:

- Give Sidekiq enough time to finish active jobs during termination.
- Set a shutdown timeout longer than the longest normal job.
- Make the platform stop timeout longer than Sidekiq's graceful shutdown timeout.
- Do not scale workers below zero for an availability-critical queue.

---

## 19. Redis persistence and durability

Redis does not automatically become a durable queue by running in production.

| Persistence mode | Behavior | Tradeoff |
|---|---|---|
| RDB snapshots | Periodically saves a point-in-time copy | Fast and space-efficient; recent writes may be lost |
| AOF | Records Redis write operations | Better write durability; larger files and slower recovery |
| No persistence | Keeps state only in memory | Lowest durability; restart can delete Sidekiq state |

For important queues:

- Use managed Redis with persistence, replication, or both.
- Keep Sidekiq state separate from cache state when possible.
- Mount Redis data over `/data` in Docker.
- Test Redis restoration and worker recovery before relying on production data.
- Monitor disk usage, AOF/RDB errors, replicas, and failover.

Basic local AOF configuration:

```text
appendonly yes
appendfsync everysec
```

Sidekiq also depends on Redis memory and eviction configuration. Do not configure the Sidekiq Redis instance to evict queue keys.

---

## 20. Monitoring and health checks

Check Redis directly:

```bash
redis-cli -u "$REDIS_URL" ping
redis-cli -u "$REDIS_URL" info memory
redis-cli -u "$REDIS_URL" info persistence
redis-cli -u "$REDIS_URL" info replication
redis-cli -u "$REDIS_URL" dbsize
```

Check Sidekiq state:

```ruby
rails runner 'puts Sidekiq::Queue.all.map { |q| [q.name, q.size].inspect }'
rails runner 'puts Sidekiq::ProcessSet.new.size'
rails runner 'puts Sidekiq::RetrySet.new.size'
rails runner 'puts Sidekiq::DeadSet.new.size'
rails runner 'puts Sidekiq::ScheduledSet.new.size'
```

Useful production metrics:

- Queue depth
- Oldest job age or queue latency
- Busy worker/thread count
- Enqueue rate
- Processing and completion rate
- Retry-set and dead-set growth
- Redis memory usage
- Redis evictions
- Redis connection failures
- Job duration
- Job success/failure count
- Worker CPU and memory
- Worker restart count

Prefer SLO-based alerts. For example, alert when a critical queue's oldest job exceeds five minutes, rather than relying only on queue depth.

---

## 21. Detailed incident fixes

### Redis connection refused

```text
Redis::CannotConnectError
```

Checks:

```bash
redis-cli ping
sudo systemctl status redis-server
sudo systemctl start redis-server
ss -ltn | grep 6379
```

Fix:

- Start Redis.
- Correct `REDIS_URL`.
- For Docker or Kubernetes, use the Redis service name instead of `127.0.0.1`.
- Confirm the Redis port and network policy.
- Retry application startup when Redis starts after web or worker containers.

### Authentication failure

```text
NOAUTH Authentication required
WRONGPASS invalid username-password pair
```

Fix:

```bash
export REDIS_URL='redis://:password@host:6379/0'
redis-cli -u "$REDIS_URL" ping
```

Do not place passwords in source control or logs. Rotate credentials that have already been exposed.

### Redis TLS failure

```text
SSL_connect returned=1:ssl...
rediss:// errors
```

Fix:

- Use `rediss://` for TLS connections.
- Verify the hostname and certificate.
- Configure CA trust when the provider requires a private CA.
- Ensure the Redis port is the TLS port.
- Do not disable certificate verification in production.

### Redis out of memory

```text
OOM command not allowed when used memory > 'maxmemory'
```

Checks:

```bash
redis-cli info memory
redis-cli config get maxmemory
redis-cli config get maxmemory-policy
redis-cli --bigkeys
```

Fix:

- Increase Redis memory.
- Remove leaked or incorrect cache keys.
- Isolate Sidekiq and cache Redis instances.
- Use `noeviction` for a queue Redis instance.
- Review retry and dead-set growth.
- Use managed Redis failover and scaling.

### Redis persistence, loading, or disk issue

Checks:

```bash
redis-cli info persistence
redis-cli info replication
df -h
tail -n 100 /var/log/redis/redis-server.log
```

Fix:

- Restore disk capacity.
- Confirm RDB/AOF files can be written.
- Investigate replica lag and failover.
- Restore Redis data before resuming work where queue durability matters.
- Test persistence configuration outside the incident if possible.

### Jobs remain queued

Possible causes:

- No Sidekiq process is running.
- Sidekiq does not watch the queue.
- Web and worker use different Redis URLs.
- Workers are stopped during deployment.
- Worker processes are deadlocked or unhealthy.

Fix:

```bash
ps aux | grep '[s]idekiq'
bundle exec sidekiq -q default -q mailers
```

Verify `config/sidekiq.yml`, queue names, Redis URLs, container health, and process restarts.

### Jobs process slowly

Check:

- Queue latency
- Redis latency
- Database query count
- N+1 queries
- External API latency
- CPU and memory pressure
- Thread and connection limits

Commands:

```bash
redis-cli latency doctor
redis-cli slowlog get 20
redis-cli info stats
```

Fix the measured bottleneck before increasing concurrency. More threads can worsen database and API bottlenecks.

### `ActiveJob::DeserializationError`

Causes:

- The record was deleted.
- Global ID cannot be resolved.
- A model was renamed or removed.
- The job payload is missing required serialized data.

Fix:

```ruby
discard_on ActiveJob::DeserializationError
```

- Pass database IDs instead of full objects.
- Recreate missing records or discard only when the side effect is no longer required.
- Redeploy compatible web and worker code.
- Review the job argument and deployment version before retrying.

### `NameError` or uninitialized constant

Causes:

- A job class is missing.
- Zeitwerk naming is incorrect.
- Web and worker images use different application versions.
- Worker code started before deployment.

Fix:

```bash
bin/rails zeitwerk:check
```

Deploy matching application versions and gracefully restart workers.

### Unsupported Active Job argument

```ruby
# Avoid
SendReportJob.perform_later(report, params)

# Prefer
SendReportJob.perform_later(report.id, params.to_h.slice("format", "timezone"))
```

Use IDs and serializable primitives. Reload application state in `perform`.

### Job retry loop

Causes:

- Permanent dependency failure
- Bad arguments
- Missing credentials
- Missing data
- Retry logic has no maximum

Fix:

```ruby
discard_on MissingRecordError
retry_on TemporaryApiError, wait: :polynomially_longer, attempts: 5
```

Inspect retry and dead sets, fix the root cause, and then retry only after verifying the side effect is safe.

### Duplicate jobs or duplicate side effects

Fix:

- Enqueue after database commit.
- Make `perform` idempotent.
- Use a database lock or uniqueness flag for local side effects.
- Use external idempotency keys for provider calls.
- Avoid user double-submit paths by disabling repeated submission or using request identifiers.
- Do not rely on queue uniqueness alone unless it is intentionally configured.

### Redis evicts Sidekiq keys

Sidekiq must not share Redis with cache configuration that evicts queue keys.

Fix:

- Use separate Redis instances for cache and Sidekiq.
- Use an eviction policy that does not remove Sidekiq state.
- Monitor evictions.
- Restore missing queue state only when the Redis data is authoritative.

### Graceful shutdown

Deployments should send `TERM`, allow active jobs to finish, and wait for a bounded exit period.

```dockerfile
STOPSIGNAL SIGTERM
```

Example:

```bash
bundle exec sidekiq -t 25
```

The Sidekiq timeout must be shorter than the platform's forced kill timeout and should allow the longest normal job to finish.

### Worker lost or repeatedly restarting

Check:

- OOM-killed container events
- Worker memory growth
- Slow or stuck jobs
- Redis and database failures
- Container disk or process limits

Fix:

- Reduce concurrency.
- Split heavy jobs into separate queues.
- Add job time limits.
- Fix memory leaks.
- Add worker restart metrics and alerts.

### Scheduled jobs do not execute

Check:

- The Sidekiq process is running.
- Worker clocks are synchronized.
- The scheduled timestamp is valid.
- Redis contains the scheduled set.
- The target queue is watched.

```ruby
rails runner 'p Sidekiq::ScheduledSet.new.to_a.map { |e| [e.klass, e.score, e.args] }'
```

Fix the worker, clock, Redis, or queue mismatch, then verify the scheduled job moves to the target queue.

---

## 22. Quick incident decision table

| Symptom | First check | Typical fix |
|---|---|---|
| Redis connection refused | Redis process and `REDIS_URL` | Start Redis or correct host/port |
| NOAUTH or wrong password | Redis credentials | Add the correct secret and rotate exposed credentials |
| TLS error | Protocol, CA, and certificate | Use `rediss://` with valid trust configuration |
| Queue growing | Worker count and queue names | Start workers or add measured capacity |
| High queue latency | Redis, database, external APIs | Fix the bottleneck before increasing concurrency |
| Retry set growing | Latest exception | Fix dependencies, arguments, credentials, or retry policy |
| Dead set growing | Exhausted jobs | Fix the root cause and retry only when safe |
| Redis OOM | Memory and eviction policy | Scale Redis or isolate cache and queue instances |
| Duplicate work | Transaction and provider behavior | Enqueue after commit and add idempotency |
| Missing constant | Deployment version | Redeploy matching web/worker code |
| Bad serialized argument | Active Job payload | Pass IDs and primitives and reload state |
| Scheduled jobs missing | Scheduler, clock, and target queue | Start Sidekiq and verify time and Redis state |
| Worker exits | OOM, Redis, or deployment | Inspect logs and resource limits |

---

## 23. Local verification checklist

```bash
# Redis
redis-cli ping

# Rails Redis connectivity
bin/rails runner 'require "redis"; p Redis.new(url: ENV.fetch("REDIS_URL")).ping'

# Enqueue a test job
bin/rails runner 'SendWelcomeEmailJob.perform_later(1)'

# Start Sidekiq
bundle exec sidekiq -q default -q mailers

# Verify queue size
bin/rails runner 'puts Sidekiq::Queue.new("default").size'
```

Expected result:

1. Redis returns `PONG`.
2. Rails enqueues the test job.
3. Sidekiq logs successful execution.
4. Queue size returns to normal.
5. The Retry set and Dead set do not unexpectedly grow.
