# Exception Handling

Ruby exceptions represent failures that interrupt normal control flow.
`raise` creates or re-raises an exception; `rescue` handles selected
exceptions; `ensure` runs cleanup whether the operation succeeds or fails.

```ruby
begin
  result = Integer(input)
rescue ArgumentError, TypeError => error
  warn "Invalid input: #{error.message}"
  result = nil
ensure
  puts "Input processing finished"
end
```

An optional `else` block runs only when the `begin` body completes without an
exception. Keep the rescued region narrow so unrelated bugs are not mistaken
for expected input failures.

## Exception hierarchy

Most application errors inherit from `StandardError`, which is what a bare
`rescue` catches. Avoid rescuing `Exception`: it also includes process-level
exceptions such as `SystemExit` and `Interrupt`.

Create a specific exception when callers need to distinguish a domain failure:

```ruby
class InsufficientFundsError < StandardError; end

raise InsufficientFundsError, "Balance is too low"
```

Rescue the expected class, handle or add useful context, and re-raise with
`raise` when the current layer cannot recover. Avoid `retry` without a bounded
condition; an unchanged failure can create an infinite loop.

## Cleanup and error design

Prefer APIs that guarantee cleanup, such as `File.open` with a block. Use
`ensure` when cleanup must happen regardless:

```ruby
resource = acquire_resource
begin
  resource.process
ensure
  resource.close
end
```

Do not silently turn failures into success-shaped defaults. Log or report
errors at an appropriate boundary, preserve the original exception when
re-raising, and include actionable context without exposing secrets.
