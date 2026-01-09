# utils/progress.sh - spinners and progress
# shellcheck shell=bash

__SPIN_PID=""; __SPIN_MSG=""

# Cleanup handler for spinner - ensures background process is killed
__spin_cleanup() {
  if [ -n "$__SPIN_PID" ]; then
    kill "$__SPIN_PID" >/dev/null 2>&1
    wait "$__SPIN_PID" 2>/dev/null
    __SPIN_PID=""
    printf "\r\033[K" >&2
  fi
}

__spin_start() {
  __SPIN_MSG="$*"
  __isatty 2 || return 0
  [ "${__LOG_PRINT:-1}" -eq 0 ] && return 0
  local frames='|/-\\'
  (
    # Ignore signals in subshell - parent will kill us
    trap '' INT TERM
    i=0
    while :; do
      printf "\r%s%s %s%s" "$__CLR_BLUE" "${frames:i++%4:1}" "$__SPIN_MSG" "$__CLR_RESET" >&2
      sleep 0.1
    done
  ) & __SPIN_PID=$!
  # Set trap to cleanup spinner on exit/interrupt
  trap '__spin_cleanup' EXIT INT TERM
}

__spin_stop() {
  local rc=${1:-0}
  __spin_cleanup
  # Remove the trap after cleanup
  trap - EXIT INT TERM
  [ $rc -eq 0 ] && __ok "$__SPIN_MSG" || __error "$__SPIN_MSG (failed)"
  return $rc
}

__with_spinner() { # __with_spinner "msg" cmd ...
  local msg="$1"; shift
  if __has gum && __isatty 2 && [ "${__LOG_PRINT:-1}" -eq 1 ]; then
    gum spin --title "$msg" -- "$@"
    return $?
  fi
  __spin_start "$msg"
  "$@"; local rc=$?
  __spin_stop $rc
  return $rc
}

__progress_pipe() { # __progress_pipe "msg" (reads percentages from stdin)
  local msg="$1"
  if __has gum && __isatty 2 && [ "${__LOG_PRINT:-1}" -eq 1 ]; then
    gum progress --title "$msg"
  else
    cat >/dev/null
  fi
}
