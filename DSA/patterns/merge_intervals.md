# Merge Intervals

## When to use
- Intervals overlap.
- Insert a range into existing ranges.
- Find meeting conflicts or the union of ranges.

## Template
```ruby
intervals.sort_by!(&:first)
merged = []

intervals.each do |start_value, end_value|
  if merged.empty? || start_value > merged[-1][1]
    merged << [start_value, end_value]
  else
    merged[-1][1] = [merged[-1][1], end_value].max
  end
end
```

## Example: Merge intervals

```ruby
# LeetCode 56
def merge(intervals)
  intervals.sort_by!(&:first)
  merged = []

  intervals.each do |interval|
    if merged.empty? || interval[0] > merged[-1][1]
      merged << interval.dup
    else
      merged[-1][1] = [merged[-1][1], interval[1]].max
    end
  end

  merged
end
```

- Time: O(n log n)
- Extra space: O(n)
