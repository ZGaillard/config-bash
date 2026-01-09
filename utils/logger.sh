# utils/logger.sh - log routing and levels
# shellcheck shell=bash

__log_default_path() {
  local cmd="$1"
  local dir="$PWD/${BASH_LOG_DIR_NAME}"
  local ts
  ts=$(date +"${BASH_LOG_TIME_FMT}")
  local base="${cmd}-${ts}.log"
  local path="$dir/$base"
  if [ -e "$path" ]; then
    path="$dir/${cmd}-${ts}-$$.log"
  fi
  echo "$path"
}

__log_init() { # __log_init <cmd> [file]
  local cmd="$1"; local file="$2"
  local dir="$PWD/${BASH_LOG_DIR_NAME}"
  mkdir -p "$dir" || return 1
  if [ -n "$file" ]; then
    file="$(basename -- "$file")"
    __LOG_FILE="$dir/$file"
  else
    __LOG_FILE="$(__log_default_path "$cmd")"
  fi
}

__log_line_plain() {
  local kind="$1"; shift
  local p
  p="$(__prefix_plain "$kind")"
  if [ -n "$p" ]; then printf "%s %s" "$p" "$*"; else printf "%s" "$*"; fi
}

__log_line_color() {
  local kind="$1"; shift
  local p
  p="$(__prefix_color "$kind")"
  if [ -n "$p" ]; then printf "%s %s" "$p" "$*"; else printf "%s" "$*"; fi
}

__log_emit() { # __log_emit <level> <kind> <stream> <message...>
  local level="$1" kind="$2" stream="$3"; shift 3
  [ "$__LOG_LEVEL" -lt "$level" ] && return 0
  local msg="$*"
  local plain
  plain="$(__log_line_plain "$kind" "$msg")"
  if [ -n "${__LOG_FILE:-}" ]; then
    printf '%s\n' "$plain" >> "$__LOG_FILE"
  fi
  if [ "${__LOG_PRINT:-1}" -eq 1 ]; then
    local color
    color="$(__log_line_color "$kind" "$msg")"
    printf '%s\n' "$color" >&"$stream"
  fi
}

__out() { # plain output honoring log/print and verbosity
  [ "$__LOG_LEVEL" -lt 1 ] && return 0
  if [ -n "${__LOG_FILE:-}" ]; then
    printf '%s\n' "$*" >> "$__LOG_FILE"
  fi
  if [ "${__LOG_PRINT:-1}" -eq 1 ]; then
    printf '%s\n' "$*"
  fi
}

__out_from() { # stream stdin honoring log/print and verbosity
  if [ "$__LOG_LEVEL" -lt 1 ]; then
    cat >/dev/null
    return 0
  fi
  if [ -n "${__LOG_FILE:-}" ]; then
    if [ "${__LOG_PRINT:-1}" -eq 1 ]; then
      tee -a "$__LOG_FILE"
    else
      cat >> "$__LOG_FILE"
    fi
  else
    if [ "${__LOG_PRINT:-1}" -eq 1 ]; then
      cat
    else
      cat >/dev/null
    fi
  fi
}

__error() { __log_emit 0 error 2 "$*"; }
__warn()  { __log_emit 1 warn 2 "$*"; }
__info()  { __log_emit 1 info 2 "$*"; }
__ok()    { __log_emit 1 ok 2 "$*"; }
__more()  { __log_emit 2 info 2 "$*"; }
__debug() { __log_emit 3 debug 2 "$*"; }

# error + return nonzero (default 2)
#   __die "msg"       -> return 2
#   __die 127 "msg"   -> return 127
__die() {
  local code=2
  case "$1" in [0-9]|[0-9][0-9]|[0-9][0-9][0-9]) code="$1"; shift ;; esac
  __error "$@"
  return "$code"
}
