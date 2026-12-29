# Ruby Security Notes

Treat external input as untrusted, including request parameters, files,
environment variables, database values, and data from other services.

## Avoid evaluating untrusted code

Do not pass untrusted input to `eval`, `instance_eval`, or similar evaluation
methods. Avoid using `send` with user-controlled method names; use explicit
allowlists and public APIs.

## Deserialization

Do not load untrusted data with `Marshal.load`. For YAML, use safe loading and
allow only the classes the application actually needs. JSON is a safer
interchange format for plain data, but parsed values still need validation.

## Injection and path handling

- Use parameterized SQL or ORM query APIs; do not interpolate input into SQL.
- Pass command arguments as an argument array rather than building a shell
  command string from user input.
- Validate file names and confirm resolved paths remain under the permitted
  directory.
- Escape output for its destination context (HTML, shell, SQL, and so on).

## Other common risks

- Bound input sizes and use safe regular expressions to reduce regex
  denial-of-service risk.
- Use `SecureRandom` for tokens and security-sensitive random values.
- Compare secrets with an appropriate constant-time comparison where one is
  available.
- Keep secrets out of source control and logs; use environment or secret
  management provided by the deployment platform.
- Keep dependencies updated and review vulnerability advisories.

Security controls are context-specific. Validate at trust boundaries, fail
explicitly, and avoid returning detailed internal errors to untrusted clients.
