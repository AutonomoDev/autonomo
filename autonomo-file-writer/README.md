# autonomo-file-writer

> Autonomously writes files in conjunction with `autonomo-file-copy` via the Autonomo CLI or standalone.

## Overview

**autonomo-file-writer** is a powerful, lightweight tool designed to streamline your workflow by automatically detecting and writing file content from your clipboard. Whether you're generating code, configs, or documents through AI-driven tools like the Autonomo CLI or manually copying formatted text, this utility handles the heavy lifting—scanning for file directives, confirming actions, and saving content to disk with minimal intervention.

Built in Rust for speed, reliability, and cross-platform compatibility, it runs as a background watcher, making it ideal for developers, AI enthusiasts, and automation pros. Pair it with `autonomo-file-copy` for a complete clipboard-based file management loop: copy files to clipboard on one side, write them autonomously on the other.

## Key Features

- **Clipboard Monitoring**: Continuously watches for changes and processes new content in real-time.
- **Directive Parsing**: Supports flexible file headers in various comment styles (e.g., `// ==== path/to/file ====`, `#### ==== path/to/file ====`, `/* ==== path/to/file ==== &*/`, `<!-- ==== path/to/file ==== -->`).
- **Smart Handling of Multiple Directives**: Automatically uses the top directive while stripping others to keep your output clean.
- **User Confirmation**: Prompts before creating new files to prevent accidental writes; skip with `--yes` for non-interactive mode.
- **Markdown Awareness**: Intelligently skips content starting with code fences (\`\`\`) to avoid processing irrelevant blocks—perfect for working with `autonomo-file-copy`.
- **Standalone or Integrated**: Run it independently or as part of the Autonomo ecosystem for seamless AI-assisted file operations.
- **Efficient Scanning**: Limits header checks to the first few lines for quick performance, even on large clipboard payloads.

## Why Use autonomo-file-writer?

In a world of AI-generated content and rapid prototyping, manually saving files from clipboards is tedious. **autonomo-file-writer** turns that into an autonomous process:
- **Boost Productivity**: Focus on creation while the tool handles persistence.
- **Error-Resistant**: Built-in stripping and confirmation reduce mistakes.
- **Extensible**: Expose constants like `LINES_TO_SCAN` and `SPECIAL_HEADER_PREFIX` for custom integrations (via the library API).
- **Secure & Lightweight**: No unnecessary dependencies; runs efficiently in the background without draining resources.

It's especially powerful when combined with AI tools that output formatted text—imagine generating entire project structures via clipboard without lifting a finger.

## Installation

Download the latest pre-built binaries from the [Releases](https://github.com/AutonomoDev/autonomo/releases) page. Available for Windows, ~macOS~, and Linux.

Extract and add to your PATH for easy access.

## Usage

Launch the tool to start monitoring your clipboard:

```bash
autonomo-file-writer
```

- It performs an initial check on startup and then polls every 500ms for changes.
- Output is logged to the console for transparency (e.g., "Found file directive for 'path/to/file'").

### Options

- `--yes`: Enable non-interactive mode—always confirm writes without prompts. Ideal for scripts or CI/CD.

Example:
```bash
autonomo-file-writer --yes
```

To stop, simply terminate the process (Ctrl+C).

## Examples

### Basic File Write

Copy this to your clipboard:

```
#### ==== ./hello.txt ====
Hello, world!
This is a multi-line example.
```

- The tool detects the directive.
- If `hello.txt` is new, it prompts: "Confirm writing to new file './hello.txt'? (y/N):"
- On confirmation, writes "Hello, world!\nThis is a multi-line example." to `./hello.txt` (strips the header if it's a special prefix on the first line).

### Handling Multiple Directives

Copy this:

```
#### ==== ./primary.rs ====
fn main() {}

// ==== ./secondary.txt ====
Ignored content.
```

- Uses the first directive (`./primary.rs`).
- Strips the second directive line from the output.
- Writes only "fn main() {}" to `./primary.rs`.

### Skipping Markdown Fences

Copy this (e.g., from `autonomo-file-copy` output):

```
```
#### ==== ./skipped.md ====
Content here.
```
```

- Detects the fence and skips processing entirely.

## Related Projects

- **autonomo-file-copy**: Complements this tool by copying files to the clipboard with directives for easy transfer and regeneration.
- **Autonomo CLI**: Integrate for AI-powered file generation workflows.

## Support & Feedback

Questions? Open an issue on GitHub. We're here to help refine your autonomous workflows!

## License

Proprietary - All rights reserved. See [LICENSE](LICENSE) for details.
