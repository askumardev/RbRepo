# Design Principles for Ruby

These are decision-making guidelines, not rules to apply mechanically. Use
them to keep code understandable and easy to change.

## SOLID

- **Single Responsibility:** give a class one focused reason to change.
- **Open/Closed:** prefer adding a new implementation behind a stable
  interface over repeatedly editing a large conditional. Do not add extension
  points without a real need.
- **Liskov Substitution:** a subtype should honor the behavior its callers
  expect from the parent type.
- **Interface Segregation:** keep collaborators' interfaces small and
  specific rather than requiring clients to depend on unused methods.
- **Dependency Inversion:** high-level policy should depend on abstractions
  or stable behavior, not details such as a particular database adapter.

Ruby uses duck typing, so an abstraction can be a documented set of methods;
it does not always need a base class or interface declaration.

## DRY, KISS, and YAGNI

- **DRY (Don't Repeat Yourself):** give each piece of knowledge one clear
  source of truth. Similar-looking code is not necessarily the same knowledge;
  premature abstraction can make changes harder.
- **KISS (Keep It Simple):** prefer the smallest design that makes the
  behavior clear and correct.
- **YAGNI (You Aren't Gonna Need It):** do not build speculative features or
  configurability before a real requirement exists.

These principles can be in tension. A little duplication may be clearer than
an abstraction that couples unrelated behaviors.

## Dependency injection

Dependency injection means supplying an object's collaborators instead of
having it construct hidden dependencies internally. Constructor injection is
straightforward in Ruby:

```ruby
class OrderService
  def initialize(repository:, notifier:)
    @repository = repository
    @notifier = notifier
  end

  def ship(order_id)
    order = @repository.find(order_id)
    @notifier.shipped(order)
  end
end
```

Production code can pass real collaborators; a test can pass small fakes.
This improves replaceability and makes dependencies visible. Keep injection
focused—do not create a large dependency container for a small application.

For composition and delegation examples, see
[methods without inheritance](../rb_methods_without_inheritence.md).
