# utils/deps.sh - dependency checks
# shellcheck shell=bash

__has() { command -v "$1" >/dev/null 2>&1; }

# Find a system binary, ignoring ~/.bash/commands shadowing
__sys_cmd() { # __sys_cmd <name>
  local name="$1"
  local path
  path=$(command -v "$name" 2>/dev/null) || return 1
  if [ -n "${BASH_CMD_DIR:-}" ] && [ "$path" = "$BASH_CMD_DIR/$name" ]; then
    local saved="$PATH"
    PATH="${PATH#"$BASH_CMD_DIR:"}"
    path=$(command -v "$name" 2>/dev/null) || { PATH="$saved"; return 1; }
    PATH="$saved"
  fi
  printf '%s\n' "$path"
}
