# Cyclic Sort

## When to use
- Values are distinct and belong to `1..n`.
- Find missing, duplicate, or misplaced values.
- Replace one element at a time until every index is correct.

## Template
```ruby
index = 0

while index < nums.length
  correct_index = nums[index] - 1

  if nums[index] != nums[correct_index]
    nums[index], nums[correct_index] = nums[correct_index], nums[index]
  else
    index += 1
  end
end
```

## Example: Missing number

```ruby
# LeetCode 268
def missing_number(nums)
  index = 0

  while index < nums.length
    number = nums[index]
    if number < nums.length && number != nums[number]
      nums[index], nums[number] = nums[number], nums[index]
    else
      index += 1
    end
  end

  nums.each_with_index { |number, i| return i if number != i }
  nums.length
end
```

- Time: O(n)
- Extra space: O(1)
