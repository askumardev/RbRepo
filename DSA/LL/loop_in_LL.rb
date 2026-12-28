# ruby program to detect loop in a linked list using Floyd's Cycle-Finding Algorithm
# ruby DSA/LL/loop_in_LL.rb

class Node
  attr_accessor :data, :next

  def initialize(data)
    @data = data
    @next = nil
  end
end

def detect_loop(head)
  slow = head
  fast = head

  while fast && fast.next
    slow = slow.next
    fast = fast.next.next

    return true if slow == fast
  end

  false
end

# Create linked list
head = Node.new(10)
second = Node.new(20)
third = Node.new(30)
fourth = Node.new(40)
fifth = Node.new(50)

# Connect nodes
head.next = second
second.next = third
third.next = fourth
fourth.next = fifth

# Create loop: 50 -> 30
fifth.next = third

# Check for loop
if detect_loop(head)
  puts "Loop detected"
else
  puts "No loop detected"
end