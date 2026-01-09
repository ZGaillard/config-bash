# ~/.bash Configuration

A modular, extensible Bash configuration framework with consistent CLI behavior across all commands including help, logging, verbosity, and pretty output.

## Table of Contents

- [Quick Start](#quick-start)
- [Installation](#installation)
- [Directory Structure](#directory-structure)
- [Core Commands](#core-commands)
- [All Commands Reference](#all-commands-reference)
- [Aliases Reference](#aliases-reference)
- [Common Options](#common-options)
- [Utilities API](#utilities-api)
- [Configuration](#configuration)
- [Creating New Commands](#creating-new-commands)
- [Testing](#testing)
- [Troubleshooting](#troubleshooting)

---

## Quick Start

```bash
# Reload configuration after changes
source ~/.bash/init.sh   # or: . breload

# List all available commands
bhelp

# Get help for any command
<command> --help

# Check if dependencies are installed
bdoctor

# Create a new command
bnew mycommand
```

---

## Installation

### Option 1: Add to .bashrc (Recommended)

Add this single line to your `~/.bashrc`:

```bash
[[ -f ~/.bash/init.sh ]] && . ~/.bash/init.sh
```

### Option 2: Manual sourcing

```bash
source ~/.bash/_core
source ~/.bash/bash_aliases
```

### Dependencies

**Required:**
- Bash 4.0+
- coreutils (standard Linux tools)

**Recommended (enhanced features):**
- `eza` - Modern ls replacement (for tree views, listings)
- `fzf` - Fuzzy finder (for interactive selection)
- `bat` - Syntax-highlighted cat
- `zoxide` - Smart directory jumping
- `glow` - Markdown renderer
- `gum` - Pretty prompts and spinners
- `rg` (ripgrep) - Fast text search

Check your dependencies:
```bash
bdoctor
```

---

## Directory Structure

```
~/.bash/
├── _core               # Main loader - sets paths, sources utilities
├── init.sh             # Single entry point for .bashrc
├── bash_aliases        # Shell aliases and helper functions
├── commands/           # One file per command (filename = command name)
│   ├── bhelp           # List commands
│   ├── bnew            # Create new command
│   ├── ...
├── utils/              # Shared utility functions
│   ├── env.sh          # Global defaults and toggles
│   ├── opts.sh         # Option parsing and help
│   ├── logger.sh       # Logging system
│   ├── io.sh           # Colors and formatting
│   ├── progress.sh     # Spinners and progress bars
│   ├── ui.sh           # Interactive prompts
│   ├── render.sh       # File rendering (bat/glow)
│   ├── deps.sh         # Dependency checks
│   ├── fs.sh           # Filesystem helpers
│   ├── sys.sh          # OS detection
│   ├── parse.sh        # Parsing helpers
│   └── clip.sh         # Clipboard operations
├── templates/          # Command template
│   └── command.sh
├── docs/               # Documentation
│   ├── README.md       # This file
│   ├── CHEATSHEET.md   # Quick reference
│   ├── STYLE.md        # Coding guidelines
│   └── ROADMAP.md      # Future plans
├── local/              # User overrides (not tracked)
│   └── env.sh          # Personal settings
└── scripts/            # Maintenance scripts
    └── test_all.sh     # Test suite
```

---

## Core Commands

These commands manage the ~/.bash configuration itself:

| Command | Description |
|---------|-------------|
| `bhelp [cmd]` | List all commands or show help for specific command |
| `bnew <name>` | Create a new command from template |
| `bdoctor` | Check tool dependencies and show installation hints |
| `breload` | Reload ~/.bash configuration in current shell |
| `bpaths` | Show ~/.bash path variables |
| `blog [-L\|-t]` | List or view command logs |
| `bashcfg` | Manage global settings (emoji, defaults) |

---

## All Commands Reference

### Archive & Clipboard

| Command | Description | Key Options |
|---------|-------------|-------------|
| `clipboard` | Advanced clipboard operations | `-f` file, `-t` tree, `-d` dir+contents, `-P` paste |
| `extract <archive>` | Extract any archive format | Supports tar, gz, bz2, xz, zip, 7z, rar |
| `compress <out> <paths>` | Create archives | `-f` format (tar, zip, 7z) |

### Files & Directories

| Command | Description | Key Options |
|---------|-------------|-------------|
| `mk <path>` | Create file or directory | Trailing `/` creates dir |
| `backup <file>` | Copy with timestamp suffix | `-d` destination dir |
| `trash <files>` | Safe delete to system trash | Uses gio or trash-put |
| `catx <file>` | Pretty file view | Uses bat if available |
| `tree [path]` | Directory tree view | `-L` depth, `-a` all, `-d` dirs, `-S` system |

### Search & Selection

| Command | Description | Key Options |
|---------|-------------|-------------|
| `ffind [path]` | Fuzzy file finder | `-a` all files, `-d` dirs only |
| `ftext <pattern> [path]` | Search text with preview | Uses rg + fzf |
| `fopen [path]` | Open file/dir/URL via picker | `-a` all, `-d` dirs only |
| `json [file]` | Pretty print JSON | `-m` minify |

### Navigation

| Command | Description | Key Options |
|---------|-------------|-------------|
| `proj [--root dir]` | Select project directory | Prints path for cd |
| `recent` | List recent directories | Uses zoxide |
| `cdup [n]` | Print parent directory path | n = levels up (default 1) |
| `here` | Current directory snapshot | Shows pwd, git, tree |

### Git Commands

| Command | Description | Key Options |
|---------|-------------|-------------|
| `gpick` | Checkout branch via picker | Interactive fzf selection |
| `glog` | Pretty git log | `-n` count, `--oneline` |
| `gdiff` | Select file diff with preview | Interactive |
| `gclean` | Delete merged branches | `-n` dry-run, `-f` force |
| `gsync` | Fetch and pull with summary | Shows ahead/behind |

### System & Network

| Command | Description | Key Options |
|---------|-------------|-------------|
| `sysinfo` | System summary | OS, CPU, memory, disk |
| `disk` | Disk usage summary | `-n` top N dirs |
| `ports` | List open ports | Shows process owners |
| `proc [pattern]` | Find/kill processes | `-k` kill mode |
| `netinfo` | Network information | IPs, DNS, routes |

### Output & Display

| Command | Description | Key Options |
|---------|-------------|-------------|
| `mdview <file>` | Render markdown | Uses glow if available |
| `table` | Format stdin as table | Aligns columns |

### Utilities

| Command | Description | Key Options |
|---------|-------------|-------------|
| `timer <cmd>` | Time a command | Pretty duration output |
| `retry <cmd>` | Retry with backoff | `-n` attempts, `-w` wait, `-b` backoff |
| `watchx <cmd>` | Watch command output | `-n` interval, `-c` no-clear |

---

## Aliases Reference

### File Operations
```bash
mm      # mv with backup (mv -v --backup=numbered)
rr      # rm recursive verbose (rm -rv --preserve-root)
cc      # cp recursive verbose (cp -rv)
```

### Listings (eza-based)
```bash
ls      # eza -lh --group-directories-first
l       # eza (short)
ll      # eza -lh (long)
la      # eza -lha (long + hidden)
lt [n] [path]   # Tree view, depth n (default 2)
lr [n] [path]   # Recursive listing, depth n
```

### Navigation
```bash
z <query>   # Smart cd with zoxide
..          # cd ..
...         # cd ../..
....        # cd ../../..
.....       # cd ../../../..
~           # cd ~
-           # cd - (previous directory)
```

### Git Shortcuts
```bash
g       # git
gs      # git status -sb
ga      # git add
gc      # git commit
gp      # git push
gl      # git pull
gd      # git diff
gb      # git branch
gco     # git checkout
```

### Applications
```bash
fir     # firefox
ws      # webstorm
itj     # idea
py      # python3
```

### Utilities
```bash
cls     # clear
h       # history
j       # jobs -l
path    # show PATH entries (one per line)
now     # current datetime
week    # current week number
```

### Safety Nets
```bash
rm      # rm -I --preserve-root
mv      # mv -i (prompt before overwrite)
cp      # cp -i (prompt before overwrite)
ln      # ln -i (prompt before overwrite)
```

---

## Common Options

All commands support these standard options:

| Option | Description |
|--------|-------------|
| `-h, --help` | Show help message |
| `-q, --quiet` | Suppress all output |
| `-v, --verbose [0-3]` | Set verbosity (0=quiet, 1=normal, 2=more, 3=debug) |
| `-l, --log [file]` | Log output to ./logs/ |
| `-p, --print` | Also print when logging |
| `--definition, --def` | Print command source code |

### Verbosity Levels

- **0** (quiet): No output except errors
- **1** (normal): Standard informational output
- **2** (verbose): More detailed output
- **3** (debug): Full debug information

### Logging Example

```bash
# Log to auto-named file in ./logs/
mycommand --log

# Log to specific file
mycommand --log custom.log

# Log AND print to terminal
mycommand --log --print
```

---

## Utilities API

### Output Functions

```bash
__info "message"     # Blue info message
__warn "message"     # Yellow warning
__error "message"    # Red error
__ok "message"       # Green success
__debug "message"    # Debug (level 3 only)
__out "text"         # Plain output (respects logging)
__out_from           # Pipe output (respects logging)
```

### User Interaction

```bash
__confirm "Proceed?" [default]   # Y/n prompt, returns 0/1
__choose "Pick one" opt1 opt2    # Selection menu
__secret "Password:"             # Hidden input
```

### Dependency Checks

```bash
__has <cmd>                      # Check if command exists
__need <cmd> [hint]              # Require command or die
__need_one "label" cmd1 cmd2     # Require one of commands
```

### Filesystem

```bash
__abspath <path>                 # Get absolute path
__mktempf                        # Create temp file
__mktempd                        # Create temp directory
__with_cd <dir> <cmd...>         # Run command in directory
```

### Parsing

```bash
__is_int <val>                   # Check if integer
__is_positive_int <val>          # Check if positive integer
__is_true <val>                  # Check if true/yes/1
__parse_duration "1h30m"         # Parse to seconds
__human_size <bytes>             # Format bytes (1.5G)
```

### Progress

```bash
__spin_start "message"           # Start spinner
__spin_stop [rc]                 # Stop spinner
__with_spinner "msg" <cmd...>    # Run with spinner
```

---

## Configuration

### Global Settings

Edit `~/.bash/local/env.sh` for personal overrides:

```bash
# Disable emoji in output
export BASH_EMOJI=0

# Custom log directory name
export BASH_LOG_DIR_NAME="logs"

# Custom log timestamp format
export BASH_LOG_TIME_FMT="%Y-%m-%d_%H-%M-%S"

# Clipboard timeout (seconds)
export __CLIP_TIMEOUT=5

# Default project roots for proj command
export PROJ_ROOTS="$HOME/projects:$HOME/work"
```

### Per-Session Settings

```bash
# Temporary verbosity increase
export __LOG_LEVEL=2

# Disable printing (log only)
export __LOG_PRINT=0
```

---

## Creating New Commands

### Using bnew

```bash
bnew mycommand
# Creates: ~/.bash/commands/mycommand
# Edit and customize the generated file
```

### Manual Creation

1. Copy `templates/command.sh` to `commands/<name>`
2. Make it executable: `chmod +x commands/<name>`
3. Edit the file:

```bash
#!/usr/bin/env bash
# mycommand: one-line description
# shellcheck shell=bash

BASH_HOME="${BASH_HOME:-$HOME/.bash}"
# shellcheck disable=SC1090
. "$BASH_HOME/_core" || exit 1

mycommand() {
  __CMD_DESC="mycommand - description"
  __CMD_USAGE="mycommand [options] <args>"
  __CMD_HELP="$(cat <<'EOT'
  -x, --example    Example option
EOT
)"

  __cmd_init "mycommand" "$@" || return
  [ "${__CMD_EARLY_EXIT:-0}" -eq 1 ] && return 0
  set -- "${__CMD_ARGS[@]}"

  # Your implementation here
  __info "Hello from mycommand"
}

if [ "${BASH_SOURCE[0]}" = "$0" ]; then
  mycommand "$@"
fi
```

---

## Testing

### Run Test Suite

```bash
cd ~/.bash
scripts/test_all.sh
```

### Test Options

```bash
# Include interactive commands (require fzf/gum)
SKIP_INTERACTIVE=0 scripts/test_all.sh

# Include destructive commands (trash)
RUN_DESTRUCTIVE=1 scripts/test_all.sh
```

### Manual Testing

```bash
# Test help
mycommand --help

# Test definition output
mycommand --def

# Test logging
mycommand --log
ls logs/

# Test verbosity
mycommand -v 3
```

---

## Troubleshooting

### Commands not found

```bash
# Ensure _core is loaded
echo $BASH_HOME

# Reload configuration
source ~/.bash/init.sh
# or
. breload
```

### Missing dependencies

```bash
# Check all dependencies
bdoctor

# Install recommended tools (Ubuntu/Debian)
sudo apt install fzf ripgrep
cargo install eza bat zoxide
```

### Clipboard issues

```bash
# Check clipboard tools
which wl-copy xclip xsel

# Wayland: install wl-clipboard
sudo apt install wl-clipboard

# X11: install xclip
sudo apt install xclip
```

### Logging not working

```bash
# Check log directory
echo $BASH_LOG_DIR_NAME

# Ensure directory is writable
mkdir -p ./logs
ls -la ./logs/
```

### Slow startup

```bash
# Profile loading time
time source ~/.bash/_core

# Check for slow operations in local/env.sh
```

---

## License

MIT License - feel free to use and modify.
