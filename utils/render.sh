# utils/render.sh - rendering helpers
# shellcheck shell=bash

__render_file() { # __render_file <file>
  local f="$1"
  if __has bat; then
    bat --style=plain --paging=auto -- "$f"
  else
    cat -- "$f"
  fi
}

__render_md() { # __render_md <file>
  local f="$1"
  if __has glow; then
    glow "$f"
  else
    cat -- "$f"
  fi
}

__render_table() { # __render_table (reads stdin)
  if __has column; then
    column -t
  else
    cat
  fi
}
