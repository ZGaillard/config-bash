# utils/io.sh - colors and formatting
# shellcheck shell=bash

__isatty() { [ -t "${1:-1}" ]; }

__emoji_enabled() {
  case "${BASH_EMOJI:-1}" in
    1|true|yes|on|y) return 0 ;;
    *) return 1 ;;
  esac
}

# Initialize colors
if [ -z "${NO_COLOR:-}" ] && __has tput && __isatty 2; then
  if [ "$(tput colors 2>/dev/null || echo 0)" -ge 8 ]; then
    __CLR_RESET="$(tput sgr0)"; __CLR_BOLD="$(tput bold)"
    __CLR_RED="$(tput setaf 1)"; __CLR_GREEN="$(tput setaf 2)"; __CLR_YELLOW="$(tput setaf 3)"
    __CLR_BLUE="$(tput setaf 4)"; __CLR_CYAN="$(tput setaf 6)"; __CLR_MAGENTA="$(tput setaf 5)"
  fi
fi
: "${__CLR_RESET:=}"; : "${__CLR_BOLD:=}"
: "${__CLR_RED:=}";   : "${__CLR_GREEN:=}"; : "${__CLR_YELLOW:=}"
: "${__CLR_BLUE:=}";  : "${__CLR_CYAN:=}";  : "${__CLR_MAGENTA:=}"

__emoji_for() {
  local kind="$1"
  if __emoji_enabled; then
    case "$kind" in
      error) echo "✖" ;;
      warn)  echo "⚠" ;;
      info)  echo "ℹ" ;;
      ok)    echo "✔" ;;
      debug) echo "•" ;;
      ask)   echo "?" ;;
      *)     echo "" ;;
    esac
  else
    case "$kind" in
      error) echo "ERR" ;;
      warn)  echo "WARN" ;;
      info)  echo "INFO" ;;
      ok)    echo "OK" ;;
      debug) echo "DBG" ;;
      ask)   echo "?" ;;
      *)     echo "" ;;
    esac
  fi
}

__prefix_plain() {
  local kind="$1"; shift
  local p
  p="$(__emoji_for "$kind")"
  [ -n "$p" ] && printf "%s" "$p"
}

__prefix_color() {
  local kind="$1"
  local p
  p="$(__emoji_for "$kind")"
  case "$kind" in
    error) printf "%s%s%s" "$__CLR_RED" "$p" "$__CLR_RESET" ;;
    warn)  printf "%s%s%s" "$__CLR_YELLOW" "$p" "$__CLR_RESET" ;;
    info)  printf "%s%s%s" "$__CLR_CYAN" "$p" "$__CLR_RESET" ;;
    ok)    printf "%s%s%s" "$__CLR_GREEN" "$p" "$__CLR_RESET" ;;
    debug) printf "%s%s%s" "$__CLR_MAGENTA" "$p" "$__CLR_RESET" ;;
    *)     printf "%s" "$p" ;;
  esac
}
