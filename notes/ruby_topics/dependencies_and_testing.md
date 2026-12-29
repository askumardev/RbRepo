# Dependencies and Testing

## Bundler and dependency files

`Gemfile` declares the application's direct gem dependencies. `Gemfile.lock`
records the resolved versions of direct and transitive dependencies so
environments can install a consistent set.

```ruby
# Gemfile
gem "rack", "~> 3.0"
```

Use Bundler to install and run commands in the locked environment:

```sh
bundle install
bundle exec rspec
```

Commit `Gemfile.lock` for applications and executable projects. Update
dependencies deliberately, review release notes, and test the resulting
lockfile. Semantic versioning communicates compatibility intent, not a
guarantee that an upgrade has no behavior changes.

## Test levels

- **Unit tests** exercise a small class or function in isolation.
- **Integration tests** check collaboration between components.
- **System tests** exercise user-visible flows through a running application.

Use the smallest test that verifies the behavior. Test public outcomes and
important edge cases rather than implementation details.

## Test doubles

- A **stub** supplies a controlled response.
- A **mock** expects a particular interaction.
- A **spy** records interactions for later assertions.

Use doubles at boundaries such as network clients or clocks. Avoid mocking
every collaborator; excessive mocks couple tests to implementation and can
miss integration errors.

## Reliable test practices

- Keep tests deterministic and isolate external services.
- Use setup and teardown to clean up state.
- Test failures and boundary conditions, not only the happy path.
- Prefer factories or explicit test data over shared mutable fixtures.
- Treat coverage as a signal, not proof that behavior is correct.
- Run the repository's existing test command before considering a change done.

The repository's [README](../../README.md) documents its current RSpec command.
