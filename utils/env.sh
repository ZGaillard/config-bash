# utils/env.sh - defaults for bash tooling
# shellcheck shell=bash

: "${BASH_EMOJI:=1}"
: "${BASH_LOG_DIR_NAME:=logs}"
: "${BASH_LOG_TIME_FMT:=%Y-%m-%d_%H-%M-%S}"

# Log level: 0=quiet, 1=default, 2=more, 3=debug
: "${__LOG_LEVEL_DEFAULT:=1}"
: "${__LOG_PRINT_DEFAULT:=1}"
: "${__LOG_LEVEL:=${__LOG_LEVEL_DEFAULT}}"
: "${__LOG_PRINT:=${__LOG_PRINT_DEFAULT}}"

# Optional: set to 1 to enable command-not-found helper
: "${__CORE_CNF_ENABLE:=0}"
