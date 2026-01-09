# Command backlog

This is a complete backlog of commands to implement. Order is not final and will be
prioritized later.

## Implemented
- bashcfg, bhelp, bnew, bdoctor, breload, bpaths, blog
- clipboard, extract, compress
- mk, backup, trash, catx, tree
- ffind, ftext, fopen, json
- proj, recent, cdup, here
- gpick, glog, gdiff, gclean, gsync
- sysinfo, disk, ports, proc, netinfo
- mdview, table
- timer, retry, watchx

## Core/Meta
- bashcfg: toggle emoji, defaults
- bhelp: list available commands + descriptions
- bnew: create new command from templates/command.sh
- bdoctor: check deps (gum/fzf/bat/glow/rich) + tips
- breload: reload _core + local overrides
- bpaths: show core paths (BASH_HOME, utils, commands)
- blog: browse/tail logs in ./logs

## Clipboard/Archive
- clipboard: advanced clipboard helper
- extract: extract various archive formats
- compress: create archives (tar/zip/7z)

## Files/Dirs
- mk: create file or directory safely
- backup: copy file with timestamp suffix
- trash: safe delete to trash (optional)
- catx: pretty file view (bat fallback)
- tree: tree view with options (eza/tree fallback)

## Search/Selection
- ffind: file finder (fzf + preview)
- ftext: text search (rg + fzf)
- fopen: open file/dir/URL via picker
- json: pretty print JSON (rich) with fallback

## Navigation
- proj: jump to projects list (fzf/gum)
- recent: recent dirs/files picker
- cdup: go up N levels
- here: snapshot (pwd + git status + tree)

## Git/Dev
- gpick: checkout branch with fzf
- glog: pretty git log table
- gdiff: choose file diff with preview
- gclean: clean merged branches safely
- gsync: fetch/pull with status summary

## System/Network
- sysinfo: OS/hardware summary
- disk: disk usage + top dirs
- ports: list open ports and owners
- proc: find/kill process with fzf
- netinfo: IP/DNS/route summary

## Docs/Output
- mdview: render markdown with glow
- table: format stdin to table (rich)

## Utilities
- timer: time a command with pretty output
- retry: retry a command with backoff
- watchx: watch command with nice output
