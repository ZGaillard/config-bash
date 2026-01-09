# ~/.bash/bash_aliases - shell aliases and helper functions
# Personal/machine-specific aliases should go in local/env.sh

# =============================================================================
# File Operations
# =============================================================================
alias mm='mv -v --backup=numbered'      # move with backup
alias rr='rm -rv --preserve-root'       # remove recursive verbose
alias cc='cp -rv'                       # copy recursive verbose

# =============================================================================
# Listings (eza-based)
# =============================================================================
# Basic listings
alias ls='eza -lh --group-directories-first'
alias l='eza --group-directories-first'
alias ll='eza -lh --group-directories-first'
alias la='eza -lha --group-directories-first'

# Tree listing: lt [depth] [path] [eza-options...]
# Examples: lt        (depth 2, current dir)
#           lt 3      (depth 3, current dir)
#           lt 4 src  (depth 4, src directory)
#           lt -a     (depth 2, show hidden)
lt() {
    local depth=2 path="."
    local -a opts=(--tree --group-directories-first)

    # First arg: depth (if numeric)
    if [[ "${1:-}" =~ ^[0-9]+$ ]]; then
        depth="$1"; shift
    fi

    # Second arg: path (if exists and not an option)
    if [[ -n "${1:-}" && "${1:0:1}" != "-" && -e "$1" ]]; then
        path="$1"; shift
    fi

    # Remaining args passed to eza
    if [[ "$depth" == "0" || "$depth" -gt 99 ]]; then
        opts+=(--level=unlimited)
    else
        opts+=(--level="$depth")
    fi

    eza "${opts[@]}" "$@" -- "$path"
}

# Recursive listing: lr [depth] [path] [eza-options...]
# Similar to lt but flat output instead of tree
lr() {
    local depth="" path="."
    local -a opts=(--group-directories-first)

    # First arg: depth (if numeric)
    if [[ "${1:-}" =~ ^[0-9]+$ ]]; then
        depth="$1"; shift
    fi

    # Second arg: path (if exists and not an option)
    if [[ -n "${1:-}" && "${1:0:1}" != "-" && -e "$1" ]]; then
        path="$1"; shift
    fi

    if [[ -z "$depth" || "$depth" == "0" || "$depth" -gt 99 ]]; then
        # Unlimited recursion
        eza -R "${opts[@]}" "$@" -- "$path"
    else
        # Limited depth using find + eza
        find "$path" -maxdepth "$depth" -type d -print0 2>/dev/null | \
            while IFS= read -r -d '' dir; do
                [[ "$dir" != "$path" ]] && echo "${dir}:"
                eza "${opts[@]}" "$@" -- "$dir" 2>/dev/null
                [[ "$dir" != "$path" ]] && echo
            done
    fi
}

# =============================================================================
# Navigation
# =============================================================================
# Zoxide integration (smart cd)
z() {
    local dir
    dir="$(zoxide query "$@" 2>/dev/null)" || { echo "zoxide: no match" >&2; return 1; }
    cd "$dir" && pwd
}

# Parent directory shortcuts (simple cd, not zoxide)
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'

# Quick jumps
alias ~='cd ~'
alias -- -='cd -'  # go to previous directory

# =============================================================================
# Applications
# =============================================================================
alias fir='firefox'
alias ws='webstorm'
alias itj='idea'

# =============================================================================
# Language shortcuts
# =============================================================================
alias py='python3'
alias python='python3'

# =============================================================================
# Git shortcuts (complement the git commands in commands/)
# =============================================================================
alias g='git'
alias gs='git status -sb'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git pull'
alias gd='git diff'
alias gb='git branch'
alias gco='git checkout'

# =============================================================================
# Misc utilities
# =============================================================================
alias cls='clear'
alias h='history'
alias j='jobs -l'
alias path='echo -e ${PATH//:/\\n}'
alias now='date +"%Y-%m-%d %H:%M:%S"'
alias week='date +%V'

# Disk usage shortcuts
alias df='df -h'
alias du='du -h'

# Grep with color
alias grep='grep --color=auto'
alias egrep='egrep --color=auto'
alias fgrep='fgrep --color=auto'

# Safety nets
alias rm='rm -I --preserve-root'
alias mv='mv -i'
alias cp='cp -i'
alias ln='ln -i'
alias chown='chown --preserve-root'
alias chmod='chmod --preserve-root'
alias chgrp='chgrp --preserve-root'
