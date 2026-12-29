# Concurrency and Processes

Concurrency lets work make progress during overlapping time periods.
Parallelism means work is executing simultaneously. They are related but not
the same.

## Threads

Threads share a process's memory and can be useful for overlapping I/O work.
Shared mutable state needs coordination to avoid race conditions.

```ruby
require "thread"

counter = 0
mutex = Mutex.new

threads = 2.times.map do
  Thread.new do
    1_000.times do
      mutex.synchronize { counter += 1 }
    end
  end
end

threads.each(&:join)
puts counter
```

On MRI Ruby, the Global VM Lock (GVL) generally prevents multiple Ruby threads
from executing Ruby code in parallel at the same instant, but threads can
still help with I/O-bound work. Other Ruby implementations may differ.

Use `Queue` to pass work safely between threads. Keep critical sections short,
avoid acquiring locks in inconsistent orders, and ensure thread failures are
observed by the parent code.

## Processes

Processes have separate memory spaces and can run CPU work in parallel on
multiple cores. They cost more to start and communicate with than threads.
Forking is platform-dependent; do not assume it is available or safe in every
deployment environment.

## Fibers and Ractors

Fibers provide cooperative concurrency: code explicitly yields control.
They are lightweight but do not automatically run in parallel. A fiber
scheduler can make supported I/O operations non-blocking.

Ractors provide isolated execution and restrict sharing mutable objects.
They can enable parallel work, but require deliberate message passing and
have different constraints from threads. Use them only when their isolation
model fits the workload.

## Practical guidance

- Measure whether the workload is CPU-bound or I/O-bound.
- Bound worker counts and queues; unbounded work can exhaust memory or
  connections.
- Protect shared mutable state or prefer immutable messages.
- Design shutdown, error propagation, and retries explicitly.
- For background jobs in Rails, see the existing [background job notes](../background_job.md).
