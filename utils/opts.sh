# utils/opts.sh - common options and help
# shellcheck shell=bash

__usage() { cat -; }

__pager() {
  if [ -n "${PAGER:-}" ] && __has "$PAGER"; then "$PAGER" -R
  elif __has less; then less -R
  elif __has more; then more
  else cat
  fi
}

__need() { # __need <cmd> [hint]
  local cmd="$1"; shift || true
  if ! __has "$cmd"; then
    [ $# -gt 0 ] && __die 127 "Missing dependency: '$cmd'. $*" || __die 127 "Missing dependency: '$cmd'."
    return 127
  fi
}

__need_one() { # __need_one "label" cmd1 cmd2 ...
  local label="$1"; shift
  local c
  for c in "$@"; do __has "$c" && return 0; done
  __die 127 "Missing dependency: $label (tried: $*)."
  return 127
}

__badopt() { # __badopt <cmd> <opt>
  local cmd="$1" opt="$2"
  __die 2 "Unknown option: '$opt'. See: $cmd --help"
}
__missarg() { # __missarg <cmd> <what>
  local cmd="$1" what="$2"
  __die 2 "Missing ${what}. See: $cmd --help"
}

# Documentation helper: prefer man page, else --help/-h
# usage: doc <command>
doc() {
  local cmd="$1"
  if [ -z "$cmd" ]; then __die 2 "Usage: doc <command>"; return $?; fi
  if __has man && man -w "$cmd" >/dev/null 2>&1; then
    man "$cmd"
  elif __has "$cmd"; then
    { "$cmd" --help 2>&1 || "$cmd" -h 2>&1 || __die 1 "No help available for '$cmd'."; } | __pager
  else
    __die 127 "Unknown command '$cmd' (no man page, no executable)."
  fi
}

__cmd_help() {
  local cmd="$1"
  local usage="${__CMD_USAGE:-$cmd [options]}"
  local desc="${__CMD_DESC:-}"

  if [ -n "${__CMD_HELP_FILE:-}" ] && [ -f "$__CMD_HELP_FILE" ]; then
    if [ -n "${__LOG_FILE:-}" ] || [ "${__LOG_PRINT:-1}" -eq 0 ]; then
      cat -- "$__CMD_HELP_FILE" | __out_from
    else
      if __has glow; then
        glow "$__CMD_HELP_FILE" | __out_from
      else
        cat -- "$__CMD_HELP_FILE" | __out_from
      fi
    fi
    return 0
  fi

  {
    [ -n "$desc" ] && echo "$desc"
    echo "Usage: $usage"
    echo
    echo "Options:"
    cat <<'EOC'
  -h, --help              Show this help
  -q, --quiet             Quiet (no output)
  -v, --verbose [0-3]     Verbosity level (0=quiet, 1=default, 2=more, 3=debug)
  -l, --log [file]        Log to ./logs (no print unless -p)
  -p, --print             Also print when logging
      --definition        Print command definition
      --def               Alias for --definition
EOC
    [ -n "${__CMD_HELP:-}" ] && echo "$__CMD_HELP"
  } | __out_from
}

__cmd_definition() { # __cmd_definition <cmd> [file]
  local cmd="$1" file="$2"
  if declare -f "$cmd" >/dev/null 2>&1; then
    declare -f "$cmd" | __out_from
    return 0
  fi
  if [ -n "$file" ] && [ -f "$file" ]; then
    cat -- "$file" | __out_from
    return 0
  fi
  __die 1 "No definition found for '$cmd'."
  return 1
}

__clamp_log_level() {
  local lvl="$1"
  if ! [[ "$lvl" =~ ^[0-3]$ ]]; then
    __die 2 "Invalid verbosity level: '$lvl' (expected 0-3)"
    return 2
  fi
  __LOG_LEVEL="$lvl"
}

__cmd_init() { # __cmd_init <cmd> "$@"
  local cmd="$1"; shift
  __CMD_NAME="$cmd"
  __CMD_FILE="${BASH_SOURCE[1]}"
  __LOG_LEVEL="${__LOG_LEVEL_DEFAULT:-1}"
  __LOG_PRINT="${__LOG_PRINT_DEFAULT:-1}"
  __LOG_FILE=""
  __CMD_EARLY_EXIT=0

  local log_requested=0
  local print_requested=0
  local show_help=0
  local show_def=0
  local log_file_arg=""

  local rest=()
  while [ $# -gt 0 ]; do
    case "$1" in
      -h|--help)
        show_help=1; shift ;;
      -q|--quiet)
        __LOG_LEVEL=0; __LOG_PRINT=0; shift ;;
      -v|--verbose)
        if [ -n "${2:-}" ] && [[ "$2" =~ ^[0-3]$ ]]; then
          __clamp_log_level "$2" || return 2
          shift 2
        else
          local next=$((__LOG_LEVEL + 1))
          [ "$next" -gt 3 ] && next=3
          __LOG_LEVEL="$next"
          shift
        fi
        ;;
      -v[0-3])
        __clamp_log_level "${1#-v}" || return 2
        shift
        ;;
      --verbose=*)
        __clamp_log_level "${1#*=}" || return 2
        shift
        ;;
      -l|--log)
        log_requested=1
        if [ -n "${2:-}" ] && [ "${2#-}" = "$2" ]; then
          log_file_arg="$2"; shift 2
        else
          shift
        fi
        ;;
      --log=*)
        log_requested=1
        log_file_arg="${1#*=}"
        shift
        ;;
      -p|--print)
        print_requested=1
        __LOG_PRINT=1
        shift
        ;;
      --definition|--def)
        show_def=1; shift ;;
      --)
        shift
        rest+=("$@")
        break ;;
      *)
        rest+=("$1"); shift ;;
    esac
  done

  __CMD_ARGS=("${rest[@]}")

  if [ "$log_requested" -eq 1 ]; then
    __log_init "$__CMD_NAME" "$log_file_arg" || return 2
    if [ "$print_requested" -ne 1 ]; then
      __LOG_PRINT=0
    fi
  fi

  if [ "$show_def" -eq 1 ]; then
    __cmd_definition "$__CMD_NAME" "$__CMD_FILE"
    __CMD_EARLY_EXIT=1
    return 0
  fi
  if [ "$show_help" -eq 1 ]; then
    __cmd_help "$__CMD_NAME"
    __CMD_EARLY_EXIT=1
    return 0
  fi

  return 0
}
