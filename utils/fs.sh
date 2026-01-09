# utils/fs.sh - filesystem helpers
# shellcheck shell=bash

__abspath() { # print absolute path (does not resolve final symlink)
  local p="$1"
  [ -z "$p" ] && { pwd; return; }
  if [ -d "$p" ]; then (cd "$p" 2>/dev/null && pwd -P)
  else
    local d b; d="$(dirname -- "$p")"; b="$(basename -- "$p")"
    (cd "$d" 2>/dev/null && printf "%s/%s\n" "$(pwd -P)" "$b")
  fi
}

__mktempf() { mktemp "${TMPDIR:-/tmp}/core.XXXXXX"; }
__mktempd() { mktemp -d "${TMPDIR:-/tmp}/core.d.XXXXXX"; }

# In-place sed with cross-platform support
__sed_inplace() { # __sed_inplace 's/a/b/' file
  local expr="$1" file="$2"
  if __is_macos; then
    sed -i '' "$expr" "$file"
  else
    sed -i "$expr" "$file"
  fi
}

# Run a command within a directory (uses subshell for isolation). Usage: __with_cd DIR cmd ...
__with_cd() {
  local dir="$1"; shift || true
  ( cd "$dir" && "$@" )
}
