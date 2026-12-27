# Linked-List In-Place Reversal

## When to use
- Reverse all nodes or a range of nodes.
- Reorder or rotate a linked list.
- Reversing must not allocate a copy of the list.

## Template
```ruby
previous = nil
current = head

while current
  following = current.next
  current.next = previous
  previous = current
  current = following
end

previous
```

## Example: Reverse linked list

```ruby
# LeetCode 206
def reverse_list(head)
  previous = nil
  current = head

  while current
    following = current.next
    current.next = previous
    previous = current
    current = following
  end

  previous
end
```

- Time: O(n)
- Extra space: O(1)
