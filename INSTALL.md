# Installation

## Install from Zed Extensions

1. Open Zed Editor
2. Press `Cmd+Shift+P` (macOS) or `Ctrl+Shift+P` (Linux/Windows)
3. Type "Extensions" and select "Install Extensions"
4. Search for "JSON Props Template"
5. Click Install
6. Restart Zed if prompted

## Manual Installation

1. Clone this repository
2. Copy to your Zed extensions directory:
   - macOS/Linux: `~/.config/zed/extensions/`
   - Windows: `%APPDATA%\Zed\extensions\`
3. Restart Zed

## Development Installation

For contributing or customizing:

```bash
git clone https://github.com/kszinhu/json-props-template-extension.git
ln -s /path/to/json-props-template-extension ~/.config/zed/extensions/json-props-template
```

## Verification

Create a test file `example.json.props`:

```ruby
json.user do
  json.name "Test"
  json.email "test@example.com"
end
```

The file should have syntax highlighting and show "JSON Props Template" in the status bar.

## Troubleshooting

- Ensure the file has `.json.props` extension
- Restart Zed after installation
- Check that syntax highlighting appears correctly

## Uninstall

Use Zed's extension manager or manually delete the extension folder from your extensions directory.