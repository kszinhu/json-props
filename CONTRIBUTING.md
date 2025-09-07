# Contributing

Thanks for your interest in contributing to the JSON Props Template extension for Zed!

## Getting Started

### Prerequisites
- Zed Editor installed
- Git for version control
- Basic understanding of Tree-sitter syntax highlighting

### Development Setup

1. Fork and clone the repository
2. Create a symlink to your Zed extensions directory:
   ```bash
   ln -s $(pwd) ~/.config/zed/extensions/json-props-template
   ```
3. Restart Zed

## Making Changes

### File Structure
- `extension.toml` - Extension metadata
- `languages/json-props/config.toml` - Language configuration
- `languages/json-props/highlights.scm` - Syntax highlighting rules
- `languages/json-props/indents.scm` - Auto-indentation rules
- `languages/json-props/brackets.scm` - Bracket matching
- `languages/json-props/outline.scm` - Code outline/navigation

### Testing Your Changes

1. Create test `.json.props` files with various syntax patterns
2. Verify syntax highlighting works correctly
3. Test auto-indentation and bracket matching
4. Check code outline functionality

### Common Improvements
- Fix highlighting for specific JSON Props patterns
- Improve auto-indentation behavior
- Add support for new JSON Props methods
- Update documentation and examples

## Submitting Changes

1. Create a feature branch
2. Make your changes
3. Test thoroughly
4. Submit a pull request with:
   - Clear description of changes
   - Example code showing the improvement
   - Any relevant screenshots

## Code Style

### Tree-sitter Queries
- Use clear, descriptive comments
- Group related patterns together
- Test patterns incrementally

### Commit Messages
- Use clear, descriptive commit messages
- Reference issues when applicable

## Reporting Issues

When reporting bugs, please include:
- Zed version
- Operating system
- Sample `.json.props` code that demonstrates the issue
- Expected vs actual behavior

## Questions?

Open an issue with your question - we're happy to help!
