# Heap and Top-K

## When to use
- Find K largest, smallest, most frequent, or closest elements.
- Input is streaming.
- The full sorted result is unnecessary.

## Template
```ruby
heap = []

values.each do |value|
  heap << value
  heap.sort! # Replace this with a heap implementation in non-Ruby environments
  heap.pop if heap.length > k
end
```

Ruby's standard library does not provide a heap in the base setup, so a Ruby array with sorting is appropriate for a small reference example but not for large performance-critical inputs.

## Example: K largest elements

```ruby
# LeetCode 215
def find_kth_largest(nums, k)
  nums.sort![-k]
end
```

The array example is easy to read:
- Time: O(n log n)
- Extra space: O(1) when sorting in place

A heap implementation provides O(n log k), and the heap stores only K items.
