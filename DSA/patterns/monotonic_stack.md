# Monotonic Stack

## When to use
- Find the next or previous greater/smaller element.
- Maintain values in increasing or decreasing order.
- Process nearest visible or bounding elements.

## Template
```ruby
stack = []

nums.each_with_index do |number, index|
  while !stack.empty? && comparison_needed?(nums[stack[-1]], number)
    removed_index = stack.pop
    # nums[removed_index] resolved
  end

  stack << index
end
```

## Example: Daily temperatures

```ruby
# LeetCode 739
def daily_temperatures(temperatures)
  answer = Array.new(temperatures.length, 0)
  stack = []

  temperatures.each_with_index do |temperature, index|
    while !stack.empty? && temperature > temperatures[stack[-1]]
      previous_index = stack.pop
      answer[previous_index] = index - previous_index
    end

    stack << index
  end

  answer
end
```

- Time: O(n)
- Extra space: O(n)
