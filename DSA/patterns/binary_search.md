# Modified Binary Search

## When to use
- Input is sorted or has an ordered search space.
- The answer can be tested by a monotonic predicate.
- A minimum or maximum feasible value is requested.

## Template
```ruby
left = 0
right = n - 1

while left <= right
  middle = left + (right - left) / 2

  if nums[middle] == target
    return middle
  elsif nums[middle] < target
    left = middle + 1
  else
    right = middle - 1
  end
end

-1
```

## Example: Search in a sorted array

```ruby
# LeetCode 704
def search(nums, target)
  left = 0
  right = nums.length - 1

  while left <= right
    middle = left + (right - left) / 2
    return middle if nums[middle] == target

    if nums[middle] < target
      left = middle + 1
    else
      right = middle - 1
    end
  end

  -1
end
```

- Time: O(log n)
- Extra space: O(1)
