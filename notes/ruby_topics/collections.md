# Arrays, Hashes, and Enumerable

## Arrays

Arrays are ordered, zero-indexed collections. `<<` appends one element,
`push` appends one or more, and `unshift` inserts at the beginning.
`pop` removes from the end; `shift` removes from the beginning.

```ruby
numbers = [3, 1, 2]
numbers << 4
numbers[0]       # => 3
numbers[1..2]    # => [1, 2]
```

Use `map` to transform, `select` to keep matching elements, `reject` to
remove matching elements, and `find` to return the first match. These methods
return new results; their `!` forms (when available) mutate the receiver.

```ruby
numbers.map { |number| number * 2 }      # => [6, 2, 4, 8]
numbers.select(&:even?)                  # => [2, 4]
numbers.find { |number| number > 2 }     # => 3
```

Parallel assignment and splat unpack values:

```ruby
first, second, *remaining = [10, 20, 30, 40]
# first => 10, second => 20, remaining => [30, 40]

def total(*values)
  values.sum
end
```

## Hashes

Hashes map keys to values and preserve insertion order. Use `fetch` when a
missing key should be explicit, and `dig` for safe nested lookup.

```ruby
user = { name: "Mina", profile: { city: "Pune" } }
user.fetch(:name)                     # => "Mina"
user.dig(:profile, :city)             # => "Pune"
user.dig(:profile, :country)          # => nil
```

`merge` returns a new hash; `merge!` changes the receiver. `transform_keys`,
`transform_values`, `select`, and `reject` create useful derived hashes.
Symbol and string keys are different keys: `{ name: 1 }` and `{ "name" => 1 }`
do not refer to the same entry.

Default values are returned for missing keys but do not insert those keys:

```ruby
counts = Hash.new(0)
counts[:visits] += 1
```

A default proc can initialize entries, but avoid sharing one mutable default
object across keys:

```ruby
groups = Hash.new { |hash, key| hash[key] = [] }
groups[:fruit] << "pear"
```

## Enumerable

Many collection classes include `Enumerable`. An object becomes Enumerable
when it provides a consistent `each` method; it can then use methods such as
`map`, `any?`, `group_by`, `each_with_object`, and `reduce`.

```ruby
words = %w[ant bear cat]
lengths = words.each_with_object({}) do |word, result|
  result[word] = word.length
end
```

`reduce`/`inject` combines elements into one value. Supply an initial value
to make the result well-defined for an empty collection:

```ruby
[1, 2, 3].reduce(0) { |sum, number| sum + number } # => 6
```

Lazy enumerators defer work until values are requested, which can avoid
building intermediate arrays:

```ruby
result = (1..).lazy
  .select(&:even?)
  .map { |number| number * 3 }
  .take(3)
  .force
# => [6, 12, 18]
```

See the existing [iterator note](../iterators.rb) for introductory examples.
