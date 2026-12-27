# Dynamic Programming

## When to use
- The result depends on earlier overlapping subproblems.
- Brute-force recursion repeats the same state.
- An optimal answer is built from optimal smaller answers.

## Main approaches
1. Top-down memoization: recursion plus a cache.
2. Bottom-up tabulation: build states iteratively.
3. Space optimization: keep only required previous rows or values.

## Template
```ruby
cache = {}

solve = lambda do |state|
  return base_case if base_case?(state)
  return cache[state] if cache.key?(state)

  cache[state] = combine(
    solve.call(next_state_one(state)),
    solve.call(next_state_two(state))
  )
end
```

## Example: Climbing stairs

```ruby
# LeetCode 70
def climb_stairs(n)
  return 1 if n <= 1

  previous_two = 1
  previous_one = 1

  (2..n).each do
    current = previous_one + previous_two
    previous_two = previous_one
    previous_one = current
  end

  previous_one
end
```

- Time: O(n)
- Extra space: O(1)
