# Methods and Objects

## Method return values

A Ruby method returns the value of its last evaluated expression unless it
uses `return`. Prefer implicit returns for simple methods and explicit
returns for guard clauses.

```ruby
def area(width, height)
  width * height
end
```

## Parameters

Ruby methods support positional, optional, keyword, rest, and block parameters.
Use keyword arguments when a call has several options or when argument meaning
would otherwise be unclear.

```ruby
def connect(host, port: 443, **options, &on_error)
  # host is positional; port/options are named; on_error is a block
end

connect("example.test", port: 8443, timeout: 5) { |error| warn error }
```

`*args` gathers extra positional arguments; `**kwargs` gathers extra keyword
arguments; `&block` captures a passed block as a `Proc`. To forward a block,
use `yield` or `block.call`. Existing [Proc and lambda notes](../lambda_proc.rb)
cover their differences.

## Visibility and naming

Methods are public by default. `private` methods are internal implementation
details and cannot be called with an explicit receiver from ordinary code.
`protected` methods can be called by instances of the defining class and its
subclasses, subject to Ruby's receiver rules.

Predicate methods conventionally end in `?`, mutating methods often end in
`!`, and setters end in `=`. These suffixes communicate intent but do not
change the language semantics.

Ruby does not support defining multiple methods with the same name based on
argument types. Use optional/keyword parameters, explicit names, or
polymorphism instead.

## Method lookup and dynamic calls

Ruby searches the receiver's class/module lookup chain for a method. `super`
continues lookup after the current implementation. `method(:name)` returns a
`Method` object; `public_send` invokes a public method dynamically.

See [metaprogramming notes](../meta_programming.md) for `method_missing`,
`respond_to_missing?`, and reflection, and [mixins and delegation](../rb_methods_without_inheritence.md)
for method lookup and method reuse.

## Equality and hash keys

- `equal?` asks whether two references point to the exact same object.
- `==` asks whether values are equivalent according to the class's behavior.
- `eql?` is used by Hash key comparison; classes that define it should keep
  `hash` consistent.

If two objects are `eql?`, they must have the same `hash` value for Hash
lookups to work correctly. Mutating an object used as a Hash key can make it
hard to find again; prefer immutable keys.

## Freezing and copying

`freeze` prevents changing an object's own state through normal mutating
methods. It is shallow: referenced child objects are not automatically frozen.

`dup` and `clone` are shallow copies. Nested mutable objects remain shared.
`clone` generally preserves frozen state and singleton methods; `dup` does
not preserve singleton methods and creates an unfrozen copy. Neither performs
a deep copy.

```ruby
original = { settings: { theme: "light" } }
copy = original.dup
copy[:settings][:theme] = "dark"
original[:settings][:theme] # => "dark"; nested hash is shared
```

Use an explicit copy operation when deep-copy semantics are required.
