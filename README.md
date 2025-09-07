# JSON Props Template Extension for Zed

A Zed editor extension that provides syntax highlighting for JSON Props Template files (`.json.props`).

## What is JSON Props Template?

JSON Props Template is a Ruby DSL for building JSON, similar to JBuilder. It's used in Rails applications for creating JSON API responses and views.

## Features

- Syntax highlighting for `.json.props` files
- Support for JSON Props DSL methods (`json.set!`, `json.array!`, `json.extract!`)
- Ruby syntax highlighting within templates
- Auto-indentation and bracket matching
- Code outline for navigation

## Installation

1. Open Zed
2. Press `Cmd+Shift+P` (macOS) or `Ctrl+Shift+P` (Linux/Windows)
3. Type "Extensions" and select "Install Extensions"
4. Search for "JSON Props Template"
5. Click Install

## Example

```ruby
json.user do
  json.name "John Doe"
  json.email "john@example.com"
end

json.posts do
  json.array! @posts do |post|
    json.id post.id
    json.title post.title
  end
end

json.metadata(cache: "v1") do
  json.timestamp Time.current
end
```

## File Association

Files with `.json.props` extension are automatically recognized. These are typically found in Rails apps under `app/views/`.

## Contributing

Pull requests welcome. See [CONTRIBUTING.md](CONTRIBUTING.md) for details.

## License

MIT License - see [LICENSE](LICENSE) file.