# Autonomo File Copy (autonomo-file-copy)

![License: Proprietary](https://img.shields.io/badge/License-Proprietary-red.svg)

---

## **Instantly Fuel Your LLM Chatbots with Project Files - Get What You Need in Under 10 Seconds!**

Navigating and sharing project files with AI agents and LLM chatbots can be a time-consuming bottleneck. `autonomo-file-copy` eliminates this friction by providing an incredibly fast and intuitive way to get your code and documentation context into your AI.

**Say goodbye to tedious copy-pasting and manual searching.** With `autonomo-file-copy`, you can generate interactive file maps, select exactly what your AI needs, and have its contents ready to paste into your LLM chat in **less than 10 seconds**. Streamline your AI-assisted development, code analysis, and debugging workflows, saving you significant time and effort.

---

A command-line utility for generating, navigating, and interactively copying selected files from project file maps. This tool is a component of the Autonomo AI Programming Agent, designed to help developers and AI agents understand and interact with project file structures more efficiently.

## Features

`autonomo-file-copy` provides a rich set of features for file system interaction:

*   **File Map Generation**: Creates structured representations of a given directory's file system.
*   **Multiple Output Formats**:
    *   Generate file maps as a human-readable tree (`map` command).
    *   Output file maps in JSON format (`json` command) for programmatic consumption.
*   **Interactive File Selection**: Browse a generated file map, select one or more files by their corresponding numbers, and display their contents (the default `select` command for directories).
*   **Direct File Viewing**: Provide multiple file paths directly to the `select` command to bypass interactive selection and immediately display their contents.
*   **Extension Filtering**: Filter the file map to include only files with specific extensions or by predefined *file groups* (e.g., `code`, `script`, `data`, `text`).
*   **Exclusion Rules**: Ignore specified directories or files using the `--exclude` option (e.g., `node_modules`, `vendor`). Note that `.git` directories are always excluded.
*   **Hidden File Support**: Control visibility of hidden (dot) files and directories with the `-a` or `--all` option.
*   **Script Type Detection**: Automatically identifies and displays interpreter types for executable scripts based on their shebang lines (e.g., `php`, `python`, `sh`).
*   **Clipboard Integration**: Automatically copies the contents of selected files to the system clipboard, with a Wayland-specific fallback (`wl-copy`) on Linux. This makes feeding content to LLMs or pasting elsewhere instantaneous.
*   **File Group Display**: Use `--show-file-groups` to list all recognized file groups and their associated extensions.

## Installation

#### Via Docker

curl 

## Usage

`autonomo-file-copy` follows a `[OPTIONS] [COMMAND] [PATH...] [EXTENSIONS]` structure.

### General Syntax

```
autonomo-file-copy [OPTIONS] [COMMAND] [PATH...] [EXTENSIONS]
```

### Commands

*   `select` (default): Interactively select one or more files from the map to view its contents, or directly view multiple specified files.
*   `json`: Generate a file map in JSON format.
*   `map`: Generate a file map and print it as a tree.
*   `help`: Show the help message.

### Arguments

*   `[PATH...]`: One or more paths to map or files to view (defaults to current directory `'.'`).
    *   For `select`, multiple file paths will be viewed directly; a single path or no paths will trigger interactive selection.
*   `[EXTENSIONS]`: Optional comma-separated list of extensions to filter. This can include individual extensions (e.g., `php,html,sh`) or predefined [file groups](#file-groups) (e.g., `code,script`).

### Options

*   `-a`, `--all`: Show all files (including hidden; `.git` is always hidden).
*   `--exclude=<list>`: Comma-separated list of directory/file names to exclude.
    *   Example: `--exclude=node_modules,vendor,.git`
*   `-h`, `--help`: Show this help message.
*   `--show-file-groups`: Display file groups and their extensions.

### Examples

1.  **Interactively select files in the current directory (default command):**
    ```bash
    autonomo-file-copy
    ```
    *This is your fastest path to selecting and copying file contents for your LLM.*

2.  **Map a specified directory as a tree:**
    ```bash
    autonomo-file-copy map /path/to/project
    ```

3.  **Generate a JSON map of PHP and HTML files in a directory:**
    ```bash
    autonomo-file-copy json /path/to/project php,html
    ```

4.  **Directly view the contents of multiple specified files (ideal for feeding to LLMs):**
    ```bash
    autonomo-file-copy select file1.rs file2.rs file3.rs
    ```
    *Contents are copied to clipboard instantly.*

5.  **Interactively select files, excluding `vendor` and `cache` directories:**
    ```bash
    autonomo-file-copy . --exclude=vendor,cache
    ```

6.  **Interactively select files, filtering by `script` and `text` file groups:**
    ```bash
    autonomo-file-copy select . script,text
    ```

7.  **Display all recognized file groups and their extensions:**
    ```bash
    autonomo-file-copy --show-file-groups
    ```

## File Groups

`autonomo-file-copy` categorizes common file types into logical groups, which can be used for filtering. Use the `--show-file-groups` option to see the full list. Here are some key groups:

*   **`code`**: General programming language source files (e.g., `.rs`, `.py`, `.java`, `.cpp`).
*   **`script`**: Executable script files, often with shebangs (e.g., `.sh`, `.php`, `.py`, `.js` (Node)).
*   **`text`**: Human-readable text and documentation files (e.g., `.txt`, `.md`, `.log`).
*   **`data`**: Structured data formats (e.g., `.json`, `.csv`, `.sql`, `.yaml`).
*   **`config`**: Configuration files (e.g., `.cfg`, `.ini`, `.env`, `.toml`).
*   **`markup`**: Markup and templating languages (e.g., `.html`, `.xml`, `.blade.php`, `.twig`).
*   **`extra`**: Less common or supplementary code file extensions.

You can combine these groups and individual extensions when filtering, e.g., `autonomo-file-copy . code,text,env`.

## License

This project is proprietary. All rights are reserved by Autonomo AI, FZCO

Copyright © 2025 Autonomo AI, FZCO

## Contact

Author: Theodore R. Smith <theodore.smith@autonomo.codes>

+971 585-36-4477

*   [Autonomo AI, FZCO](https://www.autonomo.codes/)
*   [PHPExperts, Inc.](https://www.phpexperts.pro/)
*   [GitHub Repository](https://github.com/AutonomoDev/autonomo-file-copy)
