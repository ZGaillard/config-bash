# ~/.bash Cheatsheet

Quick reference for all commands and aliases. For detailed docs, see `README.md`.

---

## Meta Commands

```
bhelp              List all commands
bhelp <cmd>        Show help for command
bnew <name>        Create new command
bdoctor            Check dependencies
breload            Reload configuration (source this!)
bpaths             Show path variables
blog               List logs
blog -L            Show latest log
bashcfg            Edit settings
```

---

## Files & Archives

```
mk <path>          Create file (or dir if ends with /)
mk myfile.txt      Create file
mk mydir/          Create directory

backup <file>      Copy file with timestamp
trash <files>      Move to trash safely

catx <file>        Pretty print file (uses bat)
tree               Tree view (uses eza)
tree -L 3          Tree depth 3
tree -a            Include hidden
tree -d            Dirs only
tree -S            Use system tree

extract <archive>  Extract any archive
compress <out> <paths>    Create archive
compress backup.tar.gz ./src
compress -f zip backup.zip ./src
```

---

## Clipboard

```
clipboard -f <file>      Copy file to clipboard
clipboard -t <dir>       Copy tree to clipboard
clipboard -d <dir>       Copy tree + file contents
clipboard -P             Paste clipboard
echo "text" | clipboard  Copy stdin
clipboard -a             Append stdin to clipboard
```

---

## Search & Selection

```
ffind              Fuzzy find files
ffind -d           Fuzzy find directories
ffind -a           Include hidden files

ftext <pattern>    Search text (rg + fzf)
ftext TODO .       Search for TODO in current dir

fopen              Open file via picker
fopen -d           Open directory via picker
fopen <url>        Open URL in browser

json <file>        Pretty print JSON
json -m <file>     Minify JSON
echo '{}' | json   JSON from stdin
```

---

## Navigation

```
proj               Select project dir (prints path)
cd "$(proj)"       Jump to selected project

recent             Recent dirs (zoxide)
cdup               Parent dir path
cdup 2             Grandparent path
here               Snapshot: pwd + git + tree

z <query>          Smart cd (zoxide)
..                 cd ..
...                cd ../..
....               cd ../../..
```

---

## Git Commands

```
gpick              Checkout branch (picker)
glog               Pretty git log
glog -n 20         Last 20 commits
gdiff              View file diff (picker)
gclean             Delete merged branches
gclean -n          Dry run
gsync              Fetch + pull with summary
```

**Aliases:**
```
g                  git
gs                 git status -sb
ga                 git add
gc                 git commit
gp                 git push
gl                 git pull
gd                 git diff
gb                 git branch
gco                git checkout
```

---

## System & Network

```
sysinfo            System summary
disk               Disk usage
disk -n 10         Top 10 dirs by size
ports              List open ports
proc               Find processes (picker)
proc -k            Kill process (picker)
netinfo            Network summary
```

---

## Utilities

```
timer <cmd>        Time a command
timer sleep 2

retry <cmd>        Retry with backoff
retry -n 5 <cmd>   Retry 5 times
retry -w 2 <cmd>   Wait 2s between retries

watchx <cmd>       Watch command
watchx -n 5 <cmd>  Update every 5s

mdview <file>      Render markdown
table              Format stdin as table
```

---

## Common Options (All Commands)

```
-h, --help         Show help
-q, --quiet        Suppress output
-v, --verbose      Increase verbosity
-v 0               Quiet
-v 1               Normal (default)
-v 2               Verbose
-v 3               Debug
-l, --log          Log to ./logs/
-l mylog.txt       Log to specific file
-p, --print        Print while logging
--def              Show command source
```

---

## Listings (Aliases)

```
ls                 eza long format
l                  eza short
ll                 eza long
la                 eza long + hidden

lt                 Tree depth 2
lt 3               Tree depth 3
lt 4 src           Tree depth 4 in src/
lt -a              Tree with hidden

lr                 Recursive listing
lr 2               Recursive depth 2
```

---

## Quick Utilities (Aliases)

```
mm                 mv with backup
rr                 rm recursive
cc                 cp recursive

cls                clear
h                  history
j                  jobs -l
path               Show PATH (one per line)
now                Current datetime
week               Week number

py                 python3
fir                firefox
ws                 webstorm
itj                idea
```

---

## Configuration

Edit `~/.bash/local/env.sh`:

```bash
# Disable emoji
export BASH_EMOJI=0

# Log directory name
export BASH_LOG_DIR_NAME="logs"

# Clipboard timeout
export __CLIP_TIMEOUT=5

# Project directories
export PROJ_ROOTS="$HOME/projects:$HOME/work"
```

---

## Quick Troubleshooting

```bash
# Reload config
source ~/.bash/init.sh

# Check dependencies
bdoctor

# Show paths
bpaths

# Test a command
mycommand --help
mycommand --def
```

---

## Create New Command

```bash
bnew mycommand
# Edit ~/.bash/commands/mycommand
```

Template structure:
```bash
#!/usr/bin/env bash
# mycommand: description
. "$BASH_HOME/_core" || exit 1

mycommand() {
  __CMD_DESC="mycommand - description"
  __CMD_USAGE="mycommand [options]"
  __cmd_init "mycommand" "$@" || return
  [ "${__CMD_EARLY_EXIT:-0}" -eq 1 ] && return 0
  set -- "${__CMD_ARGS[@]}"

  # Your code here
  __info "Hello"
}

[ "${BASH_SOURCE[0]}" = "$0" ] && mycommand "$@"
```
