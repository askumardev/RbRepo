# Breadth-First Search

## When to use
- Find shortest edges or minimum steps.
- Traverse a tree level by level.
- Explore states in increasing distance from a source.

## Template
```ruby
queue = [start]
visited = { start => true }

until queue.empty?
  node = queue.shift

  neighbors(node).each do |neighbor|
    next if visited[neighbor]

    visited[neighbor] = true
    queue << neighbor
  end
end
```

## Example: Number of islands

```ruby
# LeetCode 200
def num_islands(grid)
  return 0 if grid.empty?

  rows = grid.length
  columns = grid[0].length
  islands = 0

  rows.times do |row|
    columns.times do |column|
      next unless grid[row][column] == '1'

      islands += 1
      grid[row][column] = '0'
      queue = [[row, column]]

      until queue.empty?
        current_row, current_column = queue.shift

        [[-1, 0], [1, 0], [0, -1], [0, 1]].each do |row_delta, column_delta|
          next_row = current_row + row_delta
          next_column = current_column + column_delta
          next unless next_row.between?(0, rows - 1) &&
                      next_column.between?(0, columns - 1)
          next unless grid[next_row][next_column] == '1'

          grid[next_row][next_column] = '0'
          queue << [next_row, next_column]
        end
      end
    end
  end

  islands
end
```

- Time: O(V + E), or O(rows * columns) for a grid
- Extra space: O(V)
