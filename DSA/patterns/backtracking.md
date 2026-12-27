# Depth-First Search and Backtracking

## When to use
- Generate combinations or permutations.
- Choose or skip each candidate.
- Search a decision tree and undo choices after each branch.

## Template
```ruby
def backtrack(state, choices)
  return record_answer(state) if complete?(state)

  choices.each do |choice|
    next unless valid?(choice)

    apply(state, choice)
    backtrack(state, remaining_choices(choices, choice))
    undo(state, choice)
  end
end
```

## Example: Subsets

```ruby
# LeetCode 78
def subsets(nums)
  result = []

  generate = lambda do |start_index, current|
    result << current.dup

    (start_index...nums.length).each do |index|
      current << nums[index]
      generate.call(index + 1, current)
      current.pop
    end
  end

  generate.call(0, [])
  result
end
```

- Time: O(n * 2^n) for collecting all subsets
- Extra space: O(n) recursion and current subset
