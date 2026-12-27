# Sliding Window

## When to use
- The answer is a contiguous subarray or substring.
- A window can be expanded on the right and shrunk on the left.
- Maximum, minimum, longest, or shortest window is requested.

## Template
```ruby
left = 0

(0...n).each do |right|
  add_value(window, input[right])

  while invalid_window?(window)
    remove_value(window, input[left])
    left += 1
  end

  update_answer(window, left, right)
end
```

## Example: Minimum size subarray with sum at least target

```ruby
# LeetCode 209
def min_sub_array_len(target, nums)
  left = 0
  sum = 0
  minimum = nums.length + 1

  nums.each_with_index do |number, right|
    sum += number

    while sum >= target
      minimum = [minimum, right - left + 1].min
      sum -= nums[left]
      left += 1
    end
  end

  minimum == nums.length + 1 ? 0 : minimum
end
```

- Time: O(n)
- Extra space: O(1)
