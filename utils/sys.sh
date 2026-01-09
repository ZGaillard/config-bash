# utils/sys.sh - system helpers
# shellcheck shell=bash

__is_linux() { [ "$(uname -s)" = "Linux" ]; }
__is_macos() { [ "$(uname -s)" = "Darwin" ]; }
__is_wsl()   { grep -qiE 'microsoft|wsl' /proc/version 2>/dev/null; }

__is_root() { [ "$(id -u)" -eq 0 ]; }
__require_root() { __is_root || { __die 1 "This action requires root."; return 1; }; }

__is_sourced() { [ "${BASH_SOURCE[0]}" != "$0" ]; }
