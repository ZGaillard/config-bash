# utils/clip.sh - clipboard helpers
# shellcheck shell=bash

# Timeout for clipboard operations (seconds)
__CLIP_TIMEOUT="${__CLIP_TIMEOUT:-5}"

__clip_copy() { # copy stdin into system clipboard
  local input
  input=$(cat -)

  if [ -n "${WAYLAND_DISPLAY:-}" ] && __has wl-copy; then
    printf '%s' "$input" | timeout "$__CLIP_TIMEOUT" wl-copy 2>/dev/null
  elif __has xclip; then
    printf '%s' "$input" | timeout "$__CLIP_TIMEOUT" xclip -selection clipboard 2>/dev/null
  elif __has xsel; then
    printf '%s' "$input" | timeout "$__CLIP_TIMEOUT" xsel --clipboard --input 2>/dev/null
  else
    __die 127 "No clipboard tool found (wl-copy/xclip/xsel)."
    return $?
  fi

  local rc=$?
  if [ $rc -eq 124 ]; then
    __error "Clipboard operation timed out"
    return 1
  fi
  return $rc
}

__clip_paste() { # print clipboard to stdout
  local result rc

  if [ -n "${WAYLAND_DISPLAY:-}" ] && __has wl-paste; then
    result=$(timeout "$__CLIP_TIMEOUT" wl-paste 2>/dev/null)
    rc=$?
  elif __has xclip; then
    result=$(timeout "$__CLIP_TIMEOUT" xclip -selection clipboard -o 2>/dev/null)
    rc=$?
  elif __has xsel; then
    result=$(timeout "$__CLIP_TIMEOUT" xsel --clipboard --output 2>/dev/null)
    rc=$?
  else
    __die 127 "No clipboard tool found (wl-paste/xclip/xsel)."
    return $?
  fi

  if [ $rc -eq 124 ]; then
    __error "Clipboard operation timed out"
    return 1
  fi

  printf '%s' "$result"
  return $rc
}
