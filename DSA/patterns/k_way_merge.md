# K-Way Merge

## When to use
- Merge K sorted lists or streams.
- Process the smallest or largest item among many sorted sequences.
- External sorting or sorted data partitions are involved.

## Template
```ruby
# For each list, track list index and item index.
# Push the first item from every list into a min-heap.
# Repeatedly pop the minimum, add it to the answer,
# then push the next item from that list.
```

## Example: Merge two sorted arrays

```ruby
# Foundation for merging K sorted arrays
def merge_sorted(left, right)
  answer = []
  left_index = 0
  right_index = 0

  while left_index < left.length && right_index < right.length
    if left[left_index] <= right[right_index]
      answer << left[left_index]
      left_index += 1
    else
      answer << right[right_index]
      right_index += 1
    end
  end

  answer.concat(left[left_index..])
  answer.concat(right[right_index..])
end
```

- Two-list time: O(n + m)
- K-list time with a heap: O(N log k), where N is the total number of elements
- Extra heap space: O(k)
