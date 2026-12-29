# Memory and Performance

## Object lifetime and garbage collection

Ruby variables hold references to objects. An object can be reclaimed when it
is no longer reachable from the running program. MRI Ruby uses a generational
garbage collector: recently allocated objects are collected more frequently
than long-lived objects. Exact implementation details and tuning options vary
by Ruby version and implementation.

Garbage collection does not fix a memory leak caused by keeping references
unnecessarily. Long-lived caches, global collections, callbacks, and closures
can retain objects.

## Measure before optimizing

First identify whether a problem is CPU time, memory, I/O, or database work.
Use `Benchmark` for repeatable comparisons and a profiler for real workloads.
A tiny microbenchmark may not predict production performance.

```ruby
require "benchmark"

Benchmark.bm do |benchmark|
  benchmark.report("map") { 100.times { (1..1_000).map { |n| n * 2 } } }
  benchmark.report("each") { 100.times { (1..1_000).each { |n| n * 2 } } }
end
```

For larger systems, use suitable profiling tools (for example StackProf or
MemoryProfiler) and profile representative workloads.

## Useful optimization habits

- Choose an algorithm with appropriate complexity before micro-optimizing.
- Avoid repeated work by calculating reusable values once.
- Use lazy enumerators for large or potentially infinite sequences when
  intermediate arrays would be wasteful.
- Stream large files and responses instead of loading everything at once.
- Avoid premature memoization: caches consume memory and need invalidation.
- Reduce allocations only after profiling identifies allocation pressure.

Prefer clear code until measurements show a real bottleneck. Re-run the same
measurements after a change and check that behavior remains correct.
