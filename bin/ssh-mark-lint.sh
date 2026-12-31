#!/bin/sh
set -eu
prev=""
while IFS= read -r line; do
  case "$line" in Host\ *|IdentityFile\ *) cur=$(printf '%s\t%s' "${line%% *}" "${line#* }") ;; *) continue ;; esac
  [ "$cur" != "$prev" ] && printf '%s\n' "$cur"
  prev="$cur"
done