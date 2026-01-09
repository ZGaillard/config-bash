# utils/ui.sh - interactive helpers
# shellcheck shell=bash

__confirm() { # __confirm "Prompt?" [default_yes=0/1]
  local prompt="$1"; local def=${2:-1}; local ans
  local hint="[Y/n]"; [ "$def" -eq 0 ] && hint="[y/N]"
  while :; do
    read -r -p "$prompt $hint " ans || return 1
    ans="${ans##*( )}"; ans="${ans%%*( )}"
    [ -z "$ans" ] && { [ "$def" -eq 1 ] && return 0 || return 1; }
    case "${ans,,}" in y|yes) return 0 ;; n|no) return 1 ;; esac
  done
}

__read_secret() { # read a secret into variable name: __read_secret VAR "Prompt: "
  local __var="$1"; shift; local __prompt="${*:-Password: }"
  local __tmp
  read -r -s -p "$__prompt" __tmp || { echo; return 1; }
  echo
  printf -v "$__var" '%s' "$__tmp"
}

__choose_one() { # __choose_one "Prompt" item...
  local prompt="$1"; shift
  local items=("$@")
  if __has gum; then
    gum choose --header "$prompt" "${items[@]}"
  elif __has fzf; then
    printf '%s\n' "${items[@]}" | fzf --prompt "$prompt> "
  else
    local i
    printf '%s\n' "${items[@]}" | nl -w2 -s') '
    read -r -p "$prompt (number): " i
    [ -n "${items[$((i-1))]:-}" ] && printf '%s\n' "${items[$((i-1))]}"
  fi
}

__choose_many() { # __choose_many "Prompt" item...
  local prompt="$1"; shift
  local items=("$@")
  if __has gum; then
    gum choose --no-limit --header "$prompt" "${items[@]}"
  elif __has fzf; then
    printf '%s\n' "${items[@]}" | fzf -m --prompt "$prompt> "
  else
    local idxs i
    printf '%s\n' "${items[@]}" | nl -w2 -s') '
    read -r -p "$prompt (numbers, space-separated): " idxs
    for i in $idxs; do
      [ -n "${items[$((i-1))]:-}" ] && printf '%s\n' "${items[$((i-1))]}"
    done
  fi
}
