# Two Pointers

## When to use
- The array or string is sorted.
- Find a pair/triplet that meets a condition.
- Move pointers from opposite ends or in the same direction.
- Partition or remove elements in place.

## Template
```ruby
left = 0
right = n - 1

while left < right
  case
  when condition_met(left, right)
    # record answer
  when move_left_pointer(left, right)
    left += 1
  else
    right -= 1
  end
end
```

## Example: Valid palindrome

```ruby
# LeetCode 125
def is_palindrome(value)
  left = 0
  right = value.length - 1

  while left < right
    left += 1 while left < right && !alphanumeric?(value[left])
    right -= 1 while left < right && !alphanumeric?(value[right])

    return false if value[left].downcase != value[right].downcase

    left += 1
    right -= 1
  end

  true
end

def alphanumeric?(character)
  character.match?(/[a-z0-9]/i)
end
```

- Time: O(n)
- Extra space: O(1)
