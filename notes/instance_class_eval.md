# `instance_eval` and `class_eval`

`instance_eval` and `class_eval` are Ruby metaprogramming methods used to evaluate code with a different `self` and execution context.

They are often confused because they can both:

- Change the value of `self`
- Execute code dynamically
- Define methods
- Access private state

The receiver and block determine how the code is applied.

---

## 1. One-line difference

| Method | Receiver | Typical meaning |
|---|---|---|
| `instance_eval` | Any object | Change `self` to that object |
| `class_eval` / `module_eval` | A class or module | Change `self` to that class or module and evaluate code in that context |

```ruby
object.instance_eval do
  # self == object
end

ExampleClass.class_eval do
  # self == ExampleClass
  # self is a class, so def defines an instance method
end
```

When a class is the receiver:

```ruby
ExampleClass.instance_eval do
  # self == ExampleClass
  # def defines a singleton/class method
end

ExampleClass.class_eval do
  # self == ExampleClass
  # def defines an instance method
end
```

---

## 2. The Ruby object model

Everything is an object in Ruby, and a class is itself an instance of `Class`.

Example:

```ruby
class User
end

User.class       # => Class
User.is_a?(Class) # => true
```

This explains why class-level evaluation can produce confusing results.

```ruby
User.instance_eval do
  # self is the User object
  def find_admin
    # singleton method on User
  end
end

User.class_eval do
  # self is the User class
  def admin?
    # instance method on instances of User
  end
end
```

Result:

```ruby
User.find_admin        # works
User.new.admin?        # works
User.admin?            # NoMethodError
User.new.find_admin    # NoMethodError
```

---

## 3. `instance_eval`

`instance_eval` evaluates a string or block with the receiver as `self`.

### Block form

```ruby
class User
  def initialize(name)
    @name = name
  end
end

user = User.new("Satish")

user.instance_eval do
  p self    # => the user object
  p @name   # => "Satish"
end
```

The block can access instance variables and private instance methods as if it were running inside the object.

```ruby
class Account
  def secret
    "account-secret"
  end
  private :secret
end

account = Account.new

account.instance_eval do
  puts secret
end
```

Using `instance_eval` does not make private methods permanently public.

### String form

```ruby
user.instance_eval('@name')
# => "Satish"

user.instance_eval('secret')
```

Use the block form instead of dynamic strings whenever possible. Dynamic strings are harder to validate and debug.

### Accessing instance variables

```ruby
user.instance_eval do
  @name = "Kumar"
end

user.instance_variable_get(:@name) # => "Kumar"
```

Avoid bypassing setters unless the framework or DSL requires direct state access.

---

## 4. `instance_eval` on a class

Because a class object is still an object, `instance_eval` on a class defines singleton methods on the class itself.

```ruby
class User
end

User.instance_eval do
  def all
    "all users"
  end
end

User.all
```

The method is stored on `User`'s singleton class:

```text
User
  singleton methods -> all
  instance methods -> methods available on User instances
```

This is equivalent to:

```ruby
class << User
  def all
    "all users"
  end
end
```

It is also roughly equivalent to:

```ruby
def User.all
  "all users"
end
```

---

## 5. `class_eval`

`class_eval` is defined on `Module`, so it is used with classes or modules.

```ruby
class User
end

User.class_eval do
  def greet
    "Hello"
  end
end

User.new.greet # => "Hello"
```

The block changes `self` to `User`, but `def` inside the block creates an instance method because it is evaluated in the class context.

`class_eval` is also known as `module_eval`:

```ruby
User.class_eval do
  # code
end

User.module_eval do
  # same behavior
end
```

### Adding constants

```ruby
User.class_eval do
  STATUS = "active"
end

User::STATUS # => "active"
```

### Adding instance methods

```ruby
String.class_eval do
  def palindrome?
    downcase == downcase.reverse
  end
end

"RaceCar".palindrome? # => true
```

Warning: modifying core classes can affect the entire application. Use refinements or an explicit module when possible.

### Adding class macros

```ruby
class Model
  def self.inherited(subclass)
  end
end

Model.class_eval do
  def self.table_name
    name.downcase
  end
end
```

The examples in this guide use framework-like behavior but do not require Active Record.

---

## 6. `instance_eval` versus `class_eval`

```ruby
class Example
end

Example.instance_eval do
  def singleton_method
    "singleton"
  end
end

Example.class_eval do
  def instance_method
    "instance"
  end
end

Example.singleton_method     # => "singleton"
Example.new.instance_method  # => "instance"

# These fail:
# Example.instance_method
# Example.new.singleton_method
```

Mnemonic:

```text
instance_eval on a class:
  creates methods on the class object

class_eval on a class:
  creates methods on instances of the class
```

The receiver names are more important than the method names.

---

## 7. `instance_eval` for DSL configuration

`instance_eval` is commonly used to make DSL blocks read like configuration:

```ruby
class Router
  def initialize
    @routes = {}
  end

  def get(path)
    @routes["GET #{path}"] = yield
  end

  def inspect_routes
    @routes
  end
end

router = Router.new

router.instance_eval do
  get "/users" do
    "list users"
  end

  get "/users/:id" do
    "show user"
  end
end

router.inspect_routes
```

Inside the block:

- `self` is `router`
- `get` calls `router.get`
- `@routes` belongs to `router`

Alternative implementation:

```ruby
def configure(&block)
  instance_eval(&block)
end
```

```ruby
router.configure do
  get "/health" do
    "ok"
  end
end
```

The cleanest DSL depends on whether the block should evaluate in the application context or in the DSL object's context.

---

## 8. `instance_exec` and `class_exec`

Ruby also provides argument-accepting versions:

- `instance_exec(*args)` evaluates a block while using the receiver as `self`.
- `class_exec(*args)` / `module_exec(*args)` evaluate a block while using the module as `self`.

### `instance_exec`

```ruby
user.instance_exec("Satish") do |name|
  @name = name
end
```

This is useful when a DSL needs to receive external values.

### `class_exec`

```ruby
base_module = Module.new

String.class_exec(base_module) do |m|
  include m
end
```

The arguments are block parameters, not receiver variables.

---

## 9. Blocks and variable scope

Evaluating a block with `instance_eval` or `class_eval` changes `self`, but it does not remove access to variables from the surrounding lexical scope.

```ruby
name = "Satish"

user.instance_eval do
  @name = name
end
```

Here `name` is found in the lexical scope.

`define_method` is useful when a method must close over local variables:

```ruby
prefix = "Hello"

User.class_eval do
  define_method(:greet) do
    "#{prefix}, #{name}"
  end
end
```

Inside the method, `name` must be an instance method or local variable. This example is only intended to show that `define_method` creates a closure.

---

## 10. `def` versus `define_method`

Inside `instance_eval` or `class_eval`, `def` behavior depends on context.

```ruby
User.class_eval do
  def greet
    "Hello"
  end
end
```

The method is added to instances of `User`.

```ruby
User.instance_eval do
  def greet
    "Hello from User"
  end
end
```

The method is added to `User` itself.

Use `define_method` when the method body should capture a block or a variable:

```ruby
User.class_eval do
  define_method(:welcome) do |name|
    "Welcome, #{name}"
  end
end
```

Use `define_singleton_method` for an instance-specific singleton method:

```ruby
user.define_singleton_method(:greet) do
  "Hello from this user"
end
```

---

## 11. Singleton methods

`instance_eval` can define a method only on one object:

```ruby
first = User.new("Satish")
second = User.new("Kumar")

first.instance_eval do
  def special
    "first user only"
  end
end

first.special  # works
# second.special
# => NoMethodError
```

This creates a singleton method on `first`.

You can inspect the singleton class:

```ruby
first.singleton_methods
first.singleton_class
```

Singleton methods are useful for:

- Object-specific behavior
- Testing stubs
- Decorators
- DSL objects

They can make debugging harder if used excessively.

---

## 12. Private methods and visibility

`instance_eval` can execute private methods because the receiver becomes `self`, and Ruby allows explicit receiverless calls to private methods.

```ruby
class Service
  def run
    secret
  end

  private

  def secret
    "secret"
  end
end

service = Service.new

service.instance_eval do
  secret
  # works
end
```

Visibility is not a security boundary against metaprogramming. Private methods should not be treated as inaccessible secrets.

`send` can also call private methods but is generally more obscure:

```ruby
service.send(:secret)
```

Prefer public interfaces unless a private implementation method is intentionally tested or framework internals require it.

---

## 13. Reading and changing instance variables

### Direct inside `instance_eval`

```ruby
user.instance_eval do
  @name
end
```

### Using built-in reflection

```ruby
user.instance_variable_get(:@name)
user.instance_variable_set(:@name, "Kumar")
user.instance_variables
```

If a public setter exists, prefer it:

```ruby
user.name = "Kumar"
```

It preserves validation and callbacks.

---

## 14. Adding methods dynamically

### To one instance

```ruby
user.instance_eval do
  def sign_in
    true
  end
end
```

### To every instance

```ruby
User.class_eval do
  def sign_out
    true
  end
end
```

### To a module

```ruby
Greeting.module_eval do
  def hello
    "Hello"
  end
end
```

Included modules affect instances only after `include` or `prepend`.

---

## 15. Using `instance_eval` and `class_eval` for configuration

### Instance configuration

```ruby
class WebServer
  def initialize
    @settings = {}
  end

  def port(value)
    @settings[:port] = value
  end

  def settings
    @settings
  end
end

server = WebServer.new

server.instance_eval do
  port 3000
end

server.settings # => { port: 3000 }
```

### Class configuration

```ruby
class Plugin
  class << self
    attr_accessor :enabled
  end
end

Plugin.instance_eval do
  self.enabled = true
end

Plugin.enabled # => true
```

The second example configures the class object itself.

---

## 16. `instance_eval` and inheritance

Singleton methods from `instance_eval` behave according to singleton-class lookup.

```ruby
class Parent
end

class Child < Parent
end

Parent.instance_eval do
  def inherited_method
    "parent"
  end
end
```

Will `Child.inherited_method` work?

No, because singleton methods are not normally inherited through subclasses in the same way as class instance methods.

Use a class method defined on instances through inheritance or `self.inherited` when needed.

```ruby
class Parent
  def self.inherited_method
    "parent"
  end

  def self.inherited(subclass)
    super
  end
end

class Child < Parent
end

Child.inherited_method
```

Ruby singleton-class inheritance follows a different lookup path than regular class inheritance.

---

## 17. Common metaprogramming pattern

### Open a class and add behavior

```ruby
class User
end

User.class_eval do
  def display_name
    "#{first_name} #{last_name}"
  end
end
```

This is useful when a framework or plugin opens an existing class.

### Open a class and add class behavior

```ruby
User.instance_eval do
  def find_featured
    where(featured: true)
  end
end
```

Here `where` would be an Active Record class method in a Rails application.

### Add instance behavior to the current object

```ruby
object.instance_eval do
  def special?
    true
  end
end
```

---

## 18. Real framework usage

Framework and gem code may use these methods for DSLs and configuration:

- Opening existing classes
- Registering routes
- Defining configuration blocks
- Extending test objects
- Creating class-level macros
- Adding plugin behavior
- Executing a block in a service or context object

Conceptual example:

```ruby
class Application
  def self.configure(&block)
    config.instance_eval(&block)
  end

  def self.config
    @config ||= OpenStruct.new
  end
end

Application.configure do
  self.worker_count = 10
  self.queue = :default
end
```

This evaluates DSL block code in the context of `config`.

---

## 19. `eval` versus `*_eval`

Ruby also has `eval`, `binding.eval`, `instance_eval`, and `class_eval`.

### `eval`

```ruby
eval("puts 1 + 1", TOPLEVEL_BINDING)
```

It is not context-specific without a binding and is less safe for dynamic input.

### `instance_eval`

```ruby
object.instance_eval("...")
```

It changes `self` to the receiver.

### `class_eval`

```ruby
MyClass.class_eval("...")
```

It evaluates in the class/module context.

Never pass user input directly to `eval` or either eval variant.

---

## 20. Security concerns

Dynamic evaluation can execute arbitrary Ruby code.

Dangerous:

```ruby
object.instance_eval(params[:code])
object.instance_eval(params[:code].to_s)
```

This is code injection if the input is controlled by an untrusted user.

Safe alternatives:

- Accept predefined values
- Dispatch to allowlisted methods
- Validate and sanitize input
- Avoid `eval` for configuration files when a structured format is sufficient
- Use Ruby-only trusted configuration data

---

## 21. Lexical scope and `self`

The block passed to `instance_eval` keeps lexical variable lookup but changes `self`.

```ruby
prefix = "Hello"

object.instance_eval do
  puts prefix
  puts self
end
```

`prefix` comes from the surrounding scope, while `self` is the receiver.

Methods are resolved against the new `self`, unless Ruby can close over a local variable.

---

## 22. Method lookup example

```ruby
class User
  def greet
    "instance greet"
  end

  def self.greet
    "class greet"
  end
end

User.instance_eval do
  greet
  # "class greet"
end

User.class_eval do
  greet
  # tries the instance method lookup context, not User.greet
end
```

Inside `class_eval`, method calls resolve as they do when Ruby evaluates code inside the class definition.

---

## 23. Common mistakes

### Mistake 1: Expecting `instance_eval` to create instance methods on a class

```ruby
User.instance_eval do
  def greet
  end
end
```

This creates `User.greet`, not `User.new.greet`.

Fix:

```ruby
User.class_eval do
  def greet
  end
end
```

### Mistake 2: Expecting `class_eval` to create class methods

```ruby
User.class_eval do
  def self.greet
  end
end
```

That can create a class method, but it is more direct to use `instance_eval` or `singleton class`.

```ruby
User.singleton_class.attr_accessor :greeting
```

### Mistake 3: Using dynamic eval for ordinary configuration

Prefer regular Ruby attributes and hashes.

```ruby
config = {
  port: 3000,
  worker_count: 10
}
```

### Mistake 4: Forgetting that private state is mutable

`instance_eval` can modify instance variables without validation.

Prefer public setters and model methods.

### Mistake 5: Bypassing Active Record validation

Changing an Active Record object through `instance_variable_set` may bypass callbacks or validation.

Prefer:

```ruby
record.update!(name: "Satish")
```

### Mistake 6: Monkey-patching core classes

Avoid:

```ruby
String.class_eval do
  def my_special_method
  end
end
```

Prefer a module and explicit inclusion/prepend:

```ruby
module StringExtensions
  def my_special_method
  end
end

String.include(StringExtensions)
```

### Mistake 7: Using `instance_eval` for every DSL

Some blocks are clearer when the surrounding object remains `self` and the DSL object is yielded as an argument:

```ruby
def configure
  yield Config.new
end

configure do |config|
  config.port = 3000
end
```

Both styles are valid; choose the one that is clearer and harder to misuse.

---

## 24. Equivalent patterns

### Singleton method

```ruby
User.instance_eval do
  def find_admin
  end
end
```

Equivalent:

```ruby
class << User
  def find_admin
  end
end
```

### Instance method

```ruby
User.class_eval do
  def greet
  end
end
```

Equivalent to reopening the class:

```ruby
class User
  def greet
  end
end
```

### Instance-specific method

```ruby
user.instance_eval do
  def greet
  end
end
```

Equivalent:

```ruby
user.define_singleton_method(:greet) do
end
```

---

## 25. Interview and debugging summary

### `instance_eval`

- Available on all Ruby objects.
- Changes `self` to the receiver.
- Commonly used for object configuration and DSL blocks.
- On a class, defines singleton/class methods.
- Can access the receiver's instance variables and private methods.
- `instance_exec` accepts block arguments.

### `class_eval`

- Available on `Module`; applies to classes and modules.
- Changes `self` to the class or module.
- Defines instance methods by default.
- Used to reopen or modify an existing class or module.
- Aliased by `module_eval`.
- `class_exec` / `module_exec` accept block arguments.

### Final shortcut

```text
Object.instance_eval -> self is the object
  - on a class: class/singleton behavior

Class.class_eval -> self is the class
  - def adds an instance method

Class.instance_eval -> self is the class object
  - def adds a singleton/class method
```

Use these tools deliberately:

- `class_eval` to open a class for instance behavior
- `instance_eval` to execute code as or configure a specific object
- `instance_eval` on a class for class/singleton behavior
- `instance_exec` / `class_exec` when external arguments are required