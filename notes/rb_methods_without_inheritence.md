# Ruby: Accessing Methods Without Inheritance

## Overview

Ruby provides several ways to reuse or access behavior without creating
an inheritance relationship.

The main approaches are:

1.  `include` --- add module methods as instance methods.
2.  `extend` --- add module methods to a specific object's singleton
    class.
3.  `prepend` --- place a module before a class in the method lookup
    chain.
4.  `send` / `public_send` --- invoke a method dynamically on an object.
5.  Composition --- collaborate with another object.
6.  Delegation --- expose another object's methods through the current
    object.
7.  Refinements --- add methods to an existing class within a lexical
    scope.

------------------------------------------------------------------------

## 1. `include`: mix in instance methods

When a class includes a module, the module's instance methods become
available to instances of that class.

``` ruby
module Logger
  def log(message)
    puts "LOG: #{message}"
  end
end

class User
  include Logger
end

User.new.log("User created")
# LOG: User created
```

Multiple unrelated classes can include the same module:

``` ruby
class Order
  include Logger
end

class Payment
  include Logger
end
```

**Use it when:** several classes need the same reusable instance
behavior.

------------------------------------------------------------------------

## 2. `extend`: add methods to an object or class

`extend` adds a module's instance methods to the receiver's singleton
class.

When the receiver is a class, the methods can be called on the class
itself:

``` ruby
module Logger
  def log(message)
    puts "LOG: #{message}"
  end
end

class User
  extend Logger
end

User.log("User created")
# LOG: User created
```

You can also extend an individual object:

``` ruby
user = Object.new
user.extend(Logger)

user.log("One specific object")
```

### `include` vs `extend`

  -----------------------------------------------------------------------
  Feature                 `include`               `extend`
  ----------------------- ----------------------- -----------------------
  Adds methods to         Class/module            Receiver's
                          instance-method lookup  singleton-method lookup

  Typical call            `User.new.log`          `User.log`

  Common use              Shared instance         Class-level or
                          behavior                object-specific
                                                  behavior
  -----------------------------------------------------------------------

------------------------------------------------------------------------

## 3. `prepend`: change method lookup order

`prepend` inserts a module before the class in the method lookup chain.
This lets the module wrap or override a method while calling the
original implementation with `super`.

``` ruby
module Logging
  def save
    puts "Before save"
    super
    puts "After save"
  end
end

class User
  prepend Logging

  def save
    puts "Saving user"
  end
end

User.new.save
```

Output:

``` text
Before save
Saving user
After save
```

Inspect the lookup chain:

``` ruby
User.ancestors
# [Logging, User, Object, Kernel, BasicObject]
```

**Use it when:** you need to intercept or wrap existing behavior, for
example logging or instrumentation.

------------------------------------------------------------------------

## 4. `send` and `public_send`: invoke methods dynamically

`send` invokes a method by name on an object:

``` ruby
class Payment
  def process
    "Payment processed"
  end

  private

  def internal_check
    "Checked"
  end
end

payment = Payment.new

puts payment.send(:process)
# Payment processed

puts payment.send(:internal_check)
# Checked
```

`send` can invoke private methods. `public_send` only invokes public
methods:

``` ruby
payment.public_send(:process)
# Payment processed

payment.public_send(:internal_check)
# NoMethodError
```

**Use it when:** the method to invoke is selected dynamically by trusted
application logic.

**Security note:** Do not pass untrusted user input directly to `send`.
Prefer an allowlist and `public_send` where dynamic dispatch is
necessary.

------------------------------------------------------------------------

## 5. Composition: collaborate with another object

Composition means an object owns or receives another object and uses its
behavior. It does not inherit from that object.

``` ruby
class Logger
  def log(message)
    puts "LOG: #{message}"
  end
end

class User
  def initialize(logger: Logger.new)
    @logger = logger
  end

  def create
    @logger.log("User created")
  end
end

User.new.create
```

Here, `User` has a `Logger` object and delegates logging work to it.

Dependency injection makes the dependency replaceable and easier to
test:

``` ruby
class User
  def initialize(logger:)
    @logger = logger
  end

  def create
    @logger.log("User created")
  end
end
```

**Use it when:** one object needs another object's capability.
Composition is often preferable to inheritance because it keeps
responsibilities separate and dependencies replaceable.

------------------------------------------------------------------------

## 6. Delegation: forward a method call

Delegation exposes selected methods of another object through the
delegating object.

Ruby's standard library provides `Forwardable`; Rails also provides the
`delegate` macro.

### Rails example

``` ruby
class Address
  attr_reader :city

  def initialize(city)
    @city = city
  end
end

class User
  attr_reader :address

  def initialize
    @address = Address.new("Bengaluru")
  end

  delegate :city, to: :address
end

user = User.new

puts user.city
# Bengaluru
```

Without delegation:

``` ruby
user.address.city
```

With delegation:

``` ruby
user.city
```

**Use it when:** a class needs to expose a small part of another
object's interface without duplicating its implementation.

Avoid excessive delegation that makes object boundaries unclear.

------------------------------------------------------------------------

## 7. Refinements: locally extend an existing class

Refinements add methods to an existing class within an applicable
lexical scope. They help avoid globally modifying a class through monkey
patching.

``` ruby
module StringExtension
  refine String do
    def shout
      upcase + "!"
    end
  end
end

using StringExtension

puts "hello".shout
# HELLO!
```

Without `using StringExtension` in the applicable lexical scope, the
refinement is not active there.

### Refinement vs monkey patching

Monkey patch:

``` ruby
class String
  def shout
    upcase + "!"
  end
end
```

This changes `String`'s behavior globally for code that sees the
modification.

Refinement:

``` ruby
module StringExtension
  refine String do
    def shout
      upcase + "!"
    end
  end
end

using StringExtension
```

This activates the additional behavior only in the applicable lexical
scope.

**Use refinements sparingly:** lexical scoping can make method
availability less obvious to maintainers.

------------------------------------------------------------------------

## 8. Comparison

  -----------------------------------------------------------------------
  Approach                What it does            Typical use
  ----------------------- ----------------------- -----------------------
  `include`               Adds module instance    Shared instance
                          methods to a class's    behavior
                          lookup chain            

  `extend`                Adds module methods to  Class-level or
                          a receiver's singleton  object-specific
                          class                   behavior

  `prepend`               Places a module before  Wrapping or overriding
                          a class in method       methods
                          lookup                  

  `send`                  Dynamically invokes a   Trusted dynamic
                          method, including       dispatch
                          private methods         

  `public_send`           Dynamically invokes     Safer public dispatch
                          public methods only     

  Composition             Uses another object as  Separating
                          a collaborator          responsibilities

  Delegation              Forwards selected calls Exposing a
                          to another object       collaborator's
                                                  interface

  Refinements             Adds methods within a   Local extensions
                          lexical scope           without global monkey
                                                  patches
  -----------------------------------------------------------------------

------------------------------------------------------------------------

## 9. Interview answer

**Question: How can you reuse methods from multiple classes without
inheritance?**

A strong answer:

> I would choose the approach based on the relationship between the
> objects. If multiple classes need shared instance behavior, I can
> extract it into a module and use `include`. If I need class-level
> behavior, I can use `extend`. If I need to wrap an existing method, I
> can use `prepend` and `super`.
>
> When one object needs another object's functionality, I generally
> prefer composition and delegation. For dynamic method invocation, Ruby
> provides `send` and `public_send`. Refinements are useful when I need
> to extend an existing class locally without globally monkey-patching
> it.
>
> I avoid using inheritance just for code reuse when there is no genuine
> "is-a" relationship.

### Common follow-up questions

1.  What is the difference between `include` and `extend`?
2.  How does `prepend` affect method lookup?
3.  What is the difference between `send` and `public_send`?
4.  What is composition, and how does it differ from inheritance?
5.  What is delegation? How does Rails implement it?
6.  What are Ruby refinements?
7.  How can you inspect the method lookup chain?
8.  When would you prefer a module over a service object?

------------------------------------------------------------------------

## 10. Useful Ruby reflection commands

These commands help investigate where methods come from and how Ruby
resolves them.

``` ruby
# Inspect class/module lookup order
User.ancestors

# Inspect the class's directly defined public instance methods
User.instance_methods(false)

# Find the owner of a class method
User.method(:some_class_method).owner

# Find the owner of an instance method
User.instance_method(:some_instance_method).owner

# Find where a method was defined, when source information is available
User.instance_method(:some_instance_method).source_location

# Inspect a particular object's singleton class
user.singleton_class

# Inspect singleton-class ancestors
user.singleton_class.ancestors
```

Note: `source_location` can return `nil` for methods implemented in
native code or methods without Ruby source metadata.

------------------------------------------------------------------------

## 11. Quick practice questions

1.  Which approach adds module methods as instance methods?
    **`include`**
2.  Which approach adds module methods to a class object? **`extend`**
3.  Which approach puts a module before a class in method lookup?
    **`prepend`**
4.  Which approach is usually preferred when one object uses another
    object's functionality? **Composition**
5.  Which method forwards calls to another object in Rails?
    **`delegate`**
6.  Which dynamic invocation method can call private methods? **`send`**
7.  Which dynamic invocation method restricts calls to public methods?
    **`public_send`**
8.  Which feature locally extends an existing class? **Refinements**

------------------------------------------------------------------------

## Key takeaway

-   Use **modules** for shared behavior.
-   Use **composition** for object collaboration.
-   Use **delegation** to expose a collaborator's interface.
-   Use **prepend** to wrap or override method behavior.
-   Use **refinements** for lexically scoped extensions.
-   Use **`send` / `public_send`** for controlled dynamic dispatch.

For maintainable application design, prefer composition when objects
collaborate and modules when behavior is genuinely reusable.
