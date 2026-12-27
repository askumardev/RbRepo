# Union-Find

## When to use
- Track whether two items are in the same component.
- Repeatedly merge components.
- Detect a cycle in an undirected graph.

## Template
```ruby
def find(parent, value)
  parent[value] = find(parent, parent[value]) if parent[value] != value
  parent[value]
end

def union(parent, rank, first, second)
  first_root = find(parent, first)
  second_root = find(parent, second)
  return if first_root == second_root

  if rank[first_root] < rank[second_root]
    parent[first_root] = second_root
  elsif rank[first_root] > rank[second_root]
    parent[second_root] = first_root
  else
    parent[second_root] = first_root
    rank[first_root] += 1
  end
end
```

## Example: Redundant connection

```ruby
# LeetCode 684
def find_redundant_connection(edges)
  parent = (1..edges.length).to_h { |node| [node, node] }
  rank = Hash.new(0)

  edges.each do |first, second|
    first_root = find_root(parent, first)
    second_root = find_root(parent, second)
    return [first, second] if first_root == second_root

    if rank[first_root] < rank[second_root]
      parent[first_root] = second_root
    elsif rank[first_root] > rank[second_root]
      parent[second_root] = first_root
    else
      parent[second_root] = first_root
      rank[first_root] += 1
    end
  end
end

def find_root(parent, node)
  parent[node] = find_root(parent, parent[node]) if parent[node] != node
  parent[node]
end
```

- Time: Nearly O(1) amortized per operation with path compression and union by rank
- Extra space: O(n)
