# Trie

## When to use
- Insert, search, or prefix-match words.
- Keys share prefixes.
- The problem involves word boards or autocomplete.

## Template
```ruby
class TrieNode
  attr_accessor :children, :word

  def initialize
    @children = {}
    @word = false
  end
end

class Trie
  def initialize
    @root = TrieNode.new
  end

  def insert(word)
    node = @root
    word.each_char do |character|
      node.children[character] ||= TrieNode.new
      node = node.children[character]
    end
    node.word = true
  end
end
```

## Example: Search and prefix search

```ruby
class Trie
  def initialize
    @root = {}
  end

  def insert(word)
    node = @root

    word.each_char do |character|
      node[character] ||= {}
      node = node[character]
    end

    node[:terminal] = true
  end

  def search(word)
    node = find_node(word)
    node && node[:terminal] == true
  end

  def starts_with(prefix)
    !find_node(prefix).nil?
  end

  private

  def find_node(value)
    node = @root

    value.each_char do |character|
      return nil unless node.key?(character)
      node = node[character]
    end

    node
  end
end
```

- Time: O(word length) per operation
- Extra space: O(total characters), ignoring shared Ruby hash overhead
