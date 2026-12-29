# File Handling and I/O

## Prefer block-based resource handling

Passing a block to `File.open` ensures Ruby closes the file when the block
finishes, including when an exception is raised.

```ruby
File.open("input.txt", "r") do |file|
  file.each_line do |line|
    puts line.chomp
  end
end
```

Common modes include `"r"` (read), `"w"` (create/truncate and write), `"a"`
(append), and `"r+"` (read and write). Choose deliberately: `"w"` replaces
existing contents.

## Whole-file versus streaming operations

`File.read` is convenient for small files. For large files, iterate line by
line to avoid loading all contents into memory.

```ruby
File.foreach("large.log") do |line|
  process(line)
end
```

Use `File.exist?`, `File.file?`, and `Dir.exist?` for basic checks, but
remember a file may change between checking and opening it. Handle filesystem
errors at the operation boundary.

## Paths and directories

Use `File.join` to construct paths and avoid assuming a particular path
separator. Do not concatenate untrusted path fragments directly into file
paths; validate that the resolved path remains inside the intended directory.

```ruby
path = File.join("data", "reports", "summary.csv")
```

`Dir.glob` lists matching paths; `Dir.children` lists entries in a directory.
Use temporary-file APIs for scratch output rather than predictable filenames
that another process could pre-create.

## Structured data

Ruby's standard libraries include CSV, JSON, YAML, and Marshal support. Use
the format appropriate to the data:

```ruby
require "json"

data = JSON.parse(File.read("settings.json"))
File.write("output.json", JSON.pretty_generate(data))
```

Only deserialize trusted Marshal data. YAML deserialization can also create
unsafe objects depending on the API and permitted classes; use safe loading
for untrusted input. Never treat serialized data from an untrusted source as
trusted application objects.
