#!/usr/bin/env bash
# ~/.bash/init.sh - Single entry point to load all bash configuration
#
# Usage: Add to your .bashrc:
#   [ -f ~/.bash/init.sh ] && . ~/.bash/init.sh
#
# This file loads:
#   1. _core        - utilities, helpers, and adds commands/ to PATH
#   2. bash_aliases - shell aliases and helper functions
#   3. local/env.sh - user overrides (loaded by _core)

# Guard against double-sourcing
[[ -n "${__BASH_INIT_LOADED:-}" ]] && return
__BASH_INIT_LOADED=1

# Determine BASH_HOME
BASH_HOME="${BASH_HOME:-$HOME/.bash}"

# Verify the directory exists
if [[ ! -d "$BASH_HOME" ]]; then
    echo "Warning: ~/.bash directory not found" >&2
    return 1
fi

# Load core utilities and commands
# This also loads local/env.sh for user overrides
if [[ -f "$BASH_HOME/_core" ]]; then
    # shellcheck disable=SC1091
    . "$BASH_HOME/_core"
else
    echo "Warning: ~/.bash/_core not found" >&2
    return 1
fi

# Load aliases
if [[ -f "$BASH_HOME/bash_aliases" ]]; then
    # shellcheck disable=SC1091
    . "$BASH_HOME/bash_aliases"
fi

# Optional: Initialize zoxide if available (for z() function)
if command -v zoxide &>/dev/null; then
    eval "$(zoxide init bash)"
fi
