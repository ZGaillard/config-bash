#!/usr/bin/env bash
# command: description
# shellcheck shell=bash

BASH_HOME="${BASH_HOME:-$HOME/.bash}"
# shellcheck disable=SC1090
. "$BASH_HOME/_core" || exit 1

command_name() {
  __CMD_DESC="command_name - short description"
  __CMD_USAGE="command_name [options]"
  __CMD_HELP="$(cat <<'EOT'
  -x, --example <arg>     Example option
EOT
)"

  __cmd_init "command_name" "$@" || return
  [ "${__CMD_EARLY_EXIT:-0}" -eq 1 ] && return 0
  set -- "${__CMD_ARGS[@]}"

  # Parse command-specific options
  while [[ $# -gt 0 ]]; do
    case "$1" in
      -x|--example)
        [ -n "${2:-}" ] || { __missarg "command_name" "example"; return 2; }
        example="$2"; shift 2 ;;
      --)
        shift; break ;;
      -*) __badopt "command_name" "$1"; return 2 ;;
      *) break ;;
    esac
  done

  # Command logic here
  __info "Running command_name"
}

if [ "${BASH_SOURCE[0]}" = "$0" ]; then
  command_name "$@"
fi
