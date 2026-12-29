# Strings and Regular Expressions

## String basics

Single-quoted strings mostly treat backslashes literally. Double-quoted
strings support interpolation and escape sequences.

```ruby
name = "Mina"
'Hello, #{name}' # => "Hello, \#{name}"
"Hello, #{name}" # => "Hello, Mina"
```

Prefer interpolation or `join` over repeated concatenation when assembling
many pieces:

```ruby
parts = ["Ruby", "is", "expressive"]
sentence = parts.join(" ")
```

Strings are mutable by default. A method ending in `!` often mutates its
receiver (and may return `nil` if there was no change), but the naming
convention is not a guarantee. Use `freeze` for a string that should not be
modified:

```ruby
word = "ruby"
word.upcase       # => "RUBY"; word is unchanged
word.upcase!      # => "RUBY"; word is now "RUBY"
```

`length` counts characters, while `bytesize` counts encoded bytes. For text
from external sources, encoding can affect comparisons and transformations:

```ruby
text = "café"
text.encoding # => #<Encoding:UTF-8>
text.length   # => 4
text.bytesize # => 5 in UTF-8
```

Useful methods include `strip`, `split`, `gsub`, `sub`, `include?`,
`start_with?`, `end_with?`, `chars`, and `reverse`. `sub` replaces the first
match; `gsub` replaces all matches.

## Regular expressions

Ruby regular expressions use `/.../` or `Regexp.new`. `match` returns a
`MatchData` object (or `nil`), while `match?` returns a boolean.

```ruby
match = "order-2048".match(/\Aorder-(\d+)\z/)
match[1] # => "2048"

"order-2048".match?(/\Aorder-\d+\z/) # => true
```

Use anchors to match the whole string when validating a value. `^` and `$`
are line anchors; `\A` and `\z` mark the beginning and end of the entire
string.

Named capture groups make extracted values easier to understand:

```ruby
match = "2026-12-29".match(
  /(?<year>\d{4})-(?<month>\d{2})-(?<day>\d{2})/
)
match[:year] # => "2026"
```

Captures are strings; convert them explicitly after matching. Avoid
catastrophic backtracking patterns on untrusted, unbounded input. Prefer
simple expressions, bound input length, and test worst-case inputs.

For symbol/string distinctions, see [Symbols vs strings](../string_vs_symbol.rb).
