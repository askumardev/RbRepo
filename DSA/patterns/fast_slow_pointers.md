# Fast and Slow Pointers

## When to use
- Detect a cycle in a linked list.
- Find the middle of a linked list.
- Determine whether a sequence is circular.

## Template
```ruby
slow = head
fast = head

while fast && fast.next
  slow = slow.next
  fast = fast.next.next
  break if slow.equal?(fast)
end
```

## Example: Linked-list cycle

```ruby
# LeetCode 141
def has_cycle(head)
  slow = head
  fast = head

  while fast && fast.next
    slow = slow.next
    fast = fast.next.next
    return true if slow.equal?(fast)
  end

  false
end
```

- Time: O(n)
- Extra space: O(1)
