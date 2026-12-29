# Ruby Fundamentals

## Variables and constants

Ruby variables refer to objects; a variable does not declare a fixed type.
Common naming conventions:

```ruby
name = "Mina"          # local variable
@name = "Mina"         # instance variable
@@count = 0            # class variable; shared across a class hierarchy
$debug = false         # global variable; avoid unless truly process-wide
MAX_RETRIES = 3        # constant (uppercase by convention)
```

Prefer local or instance variables for ordinary application state. Class
variables can behave unexpectedly with inheritance, and globals make
dependencies hard to see. See [instance and class variables](../instance_vs_class_variables.rb)
for details.

Constants are looked up through Ruby's lexical and ancestor lookup rules.
Use namespaces to avoid collisions:

```ruby
module Billing
  DEFAULT_CURRENCY = "USD"
end

Billing::DEFAULT_CURRENCY
```

An uppercase constant can be reassigned, but Ruby warns about reassignment.
Freezing a constant's value prevents mutation of that object:

```ruby
SUPPORTED_FORMATS = %w[csv json].freeze
```

## Objects and truthiness

Everything in Ruby is an object. `nil`, `true`, and `false` are objects with
their own classes. Only `nil` and `false` are falsy; `0`, `""`, and `[]` are
truthy.

```ruby
if 0
  puts "This runs"
end
```

Use predicates such as `is_a?` when a specific type matters. Often, duck typing
is more flexible: call the behavior you need and let the object provide it.
See the existing [type conversion notes](../casting_or_type_conversion.rb)
for conversion differences and input-validation guidance.

## Operators and expressions

Ruby supports arithmetic, comparisons, boolean operators, ranges, and
compound assignment. Most operators are method calls with operator syntax.
Precedence still matters; use parentheses when an expression is not obvious.

```ruby
total = 10 + 3 * 2       # => 16
in_range = (1..5).include?(3)
comparison = 3 <=> 5     # => -1
```

`&&` and `||` short-circuit and return one of their operands. `and` and `or`
have lower precedence and are usually avoided in compound expressions.
`==` generally checks value equality; `equal?` checks whether two references
are the very same object.

The ternary operator is useful for short expressions, not as a substitute for
readable multi-branch logic:

```ruby
label = score >= 60 ? "pass" : "retry"
```

The safe navigation operator (`&.`) is covered in
[its own note](../safe_navigation_operator.rb).

## Control flow and guards

Ruby's `if`, `unless`, and `case` are expressions: their branches can produce
values. Use guard clauses to handle exceptional or invalid cases early.

```ruby
def greeting(name)
  return "Name required" if name.nil? || name.empty?

  "Hello, #{name}"
end
```

Use `each` for side effects, `map` to transform a collection, and `while` or
`until` when the repetition depends on a condition. `break` exits a loop,
`next` skips to the next iteration, and `redo` repeats the current iteration.
For pattern matching with `case/in`, see [advanced Ruby features](advanced_features.md).

## Input and output

`puts` prints values with a newline, `print` does not add one, and `p` prints
an inspect-style representation useful for debugging.

```ruby
print "Name: "
name = gets&.chomp
puts "Hello, #{name}"
p({ name: name })
```

Validate input before using it. In particular, do not treat a permissive
conversion such as `"abc".to_i` returning `0` as proof that the input was
valid.
