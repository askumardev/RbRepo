# Repository and Service Object

These are common application-level patterns, especially in Rails code. They
are not GoF patterns, and neither needs to be introduced when ordinary methods
already keep the design clear.

## Repository

A repository gives application code a focused interface for retrieving and
storing domain data. It can hide persistence details and make the application
depend on operations rather than a specific storage implementation.

```ruby
class UserRepository
  def initialize(records:)
    @records = records
  end

  def find_by_id(id)
    @records.find { |user| user[:id] == id }
  end

  def save(user)
    @records << user
    user
  end
end
```

In a real application, a repository may use a database, API, or another
storage mechanism. Keep its interface aligned with actual domain needs;
wrapping every ORM call in a generic repository can add indirection without
benefit.

## Service Object

A service object represents a focused operation or use case that does not
belong naturally to one model or controller. A common Ruby convention is a
`call` method.

```ruby
class RegisterUser
  def initialize(user_repository:, welcome_sender:)
    @user_repository = user_repository
    @welcome_sender = welcome_sender
  end

  def call(name:)
    raise ArgumentError, "Name is required" if name.empty?

    user = @user_repository.save(name: name)
    @welcome_sender.send_welcome(user)
    user
  end
end
```

Keep the operation cohesive and make collaborators explicit. In production,
consider what should happen if a side effect fails after data is saved;
transactions, retries, and idempotency may be needed. Avoid turning a service
object into a large class that owns unrelated workflows.

For presentation logic, see the existing [Presenter demo](../design_patterns/presenter.rb).
