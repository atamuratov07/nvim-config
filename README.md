# Neovim Configuration

Personal Neovim configuration written in Lua and managed with
[lazy.nvim](https://github.com/folke/lazy.nvim).

## Features

- LSP configuration and code completion
- Tree-sitter syntax highlighting
- Telescope file, text, and LSP navigation
- Oil filesystem editing
- Conform formatting
- Git integration
- Multiple colorschemes
- Rainbow bracket delimiters
- C++ competitive-programming compile and run commands
- Quickfix integration for compiler errors

## Requirements

### Core

- Neovim 0.10 or newer
- Git 2.19 or newer
- A terminal with true-color support

### Recommended command-line tools

- [ripgrep](https://github.com/BurntSushi/ripgrep) for Telescope text search
- [fd](https://github.com/sharkdp/fd) for fast file discovery
- Node.js and npm for JavaScript and TypeScript tooling
- A Nerd Font for interface icons

### C++

The competitive-programming commands require GNU C++ and currently expect:

```text
g++-15
```

If your compiler uses a different executable name, update the `compiler`
value in the C++ configuration module.

## Installation

Back up an existing Neovim configuration:

```sh
mv ~/.config/nvim ~/.config/nvim.backup
```

Clone the repository:

```sh
git clone git@github.com:atamuratov07/nvim-config.git ~/.config/nvim
```

Alternatively, use HTTPS:

```sh
git clone https://github.com/atamuratov07/nvim-config.git ~/.config/nvim
```

Start Neovim:

```sh
nvim
```

Lazy.nvim should bootstrap itself and install the configured plugins.

Restore the plugin revisions recorded in `lazy-lock.json`:

```vim
:Lazy restore
```

Install or inspect language servers, formatters, and linters through Mason:

```vim
:Mason
```

Check the installation:

```vim
:checkhealth
```

## C++ Workflow

While editing a C++ file:

- `<leader>cc` compiles the current file.
- `<leader>cr` compiles and runs it interactively.
- `<leader>ci` compiles and runs it using `input.txt`.

Compiled executables are stored in Neovim’s cache directory rather than
beside the source file.

Compiler errors are loaded into the quickfix list.

## Formatting

Formatting is handled through Conform.

Use:

```text
<leader>f
```

to format the current file or visual selection.

## Colorschemes

Switch colorschemes with Neovim’s standard command:

```vim
:colorscheme kanagawa-wave
```

or:

```vim
:colorscheme vscode
```
