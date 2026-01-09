# utils/parse.sh - parsing helpers
# shellcheck shell=bash

__is_true() { case "${1,,}" in 1|true|yes|on|y) return 0 ;; *) return 1 ;; esac; }
__is_int()  { [[ "$1" =~ ^-?[0-9]+$ ]]; }
__is_positive_int() { [[ "$1" =~ ^[0-9]+$ ]] && [ "$1" -gt 0 ]; }
__is_non_negative_int() { [[ "$1" =~ ^[0-9]+$ ]]; }

# Convert human duration -> seconds (supports: s, m, h, d, w)
__duration_to_seconds() {
  local s="$1"
  [[ -z "$s" ]] && { echo 0; return; }
  if [[ "$s" =~ ^([0-9]+)([smhdwSMHDW]?)$ ]]; then
    local n="${BASH_REMATCH[1]}"; local u="${BASH_REMATCH[2],,}"
    case "$u" in s|"") echo $((n))      ;;
                    m) echo $((n*60))   ;;
                    h) echo $((n*3600)) ;;
                    d) echo $((n*86400));;
                    w) echo $((n*604800));;
                    *) echo 0;; esac
  else echo 0; fi
}

# Convert seconds -> human duration (e.g., 3670 -> 1h1m10s)
__seconds_to_duration() {
  local s=${1:-0}
  local w=$((s/604800)); s=$((s%604800))
  local d=$((s/86400));  s=$((s%86400))
  local h=$((s/3600));   s=$((s%3600))
  local m=$((s/60));     s=$((s%60))
  local out=""
  [ $w -gt 0 ] && out+="${w}w"
  [ $d -gt 0 ] && out+="${d}d"
  [ $h -gt 0 ] && out+="${h}h"
  [ $m -gt 0 ] && out+="${m}m"
  [ $s -gt 0 ] || [ -z "$out" ] && out+="${s}s"
  echo "$out"
}

# Human-readable size (bytes -> e.g., 1.2K, 5.3M)
__human_size() {
  local bytes=${1:-0}
  # Use awk for floating point precision
  awk -v b="$bytes" 'BEGIN {
    units[0]="B"; units[1]="K"; units[2]="M"; units[3]="G"; units[4]="T"; units[5]="P"
    i=0
    while (b >= 1024 && i < 5) { b = b / 1024; i++ }
    if (i == 0) printf "%d%s\n", b, units[i]
    else printf "%.1f%s\n", b, units[i]
  }'
}
