# Advanced Ruby Features

## Pattern matching

Ruby pattern matching destructures and checks values. `case/in` is useful
when the shape of the data determines the behavior. It is available in Ruby
2.7 and newer; exact syntax has evolved across versions.

```ruby
response = { status: :ok, data: [10, 20] }

case response
in { status: :ok, data: [first, *rest] }
  [first, rest] # => [10, [20]]
in { status: :error, message: }
  warn message
else
  raise "Unexpected response"
end
```

Pattern matching complements ordinary conditionals; use it when matching a
structured value is clearer than manual indexing and checks.

## Struct, Data, and OpenStruct

See [Struct notes](../struct.rb) for fixed-shape mutable value objects.
`Data.define` (Ruby 3.2+) creates value objects whose members cannot be
reassigned. This is shallow immutability; mutable objects stored in a member
are not automatically frozen.

```ruby
Point = Data.define(:x, :y)
point = Point.new(x: 2, y: 3)
point.x # => 2
```

`OpenStruct` allows fields to be added dynamically and is convenient for
small, trusted, flexible data. It is generally less suitable for hot paths or
untrusted field names than `Struct` or a regular class because its interface
is dynamic.

## Delegation and standard-library tools

`Forwardable` and `SimpleDelegator` help an object forward selected methods
to another object. Prefer explicit delegation when it makes the public
interface clear.

Other useful standard-library tools include:

- `Set` for unique membership and set operations (`require "set"`).
- `BigDecimal` for decimal arithmetic where binary floating-point rounding
  is unsuitable (often used for financial calculations).
- `Rational` for exact rational values when appropriate.
- `Monitor` for reentrant synchronization; use a plain `Mutex` when that is
  sufficient.
- `Binding` for a captured variable/method context, and `TracePoint` for
  runtime tracing and diagnostics.

Choose specialized features for a concrete need; they can add complexity and
version constraints. Ractors and fibers are covered in
[concurrency notes](concurrency.md).
