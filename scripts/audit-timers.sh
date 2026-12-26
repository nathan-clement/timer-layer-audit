#!/usr/bin/env sh
trap 'exit 0' PIPE
FAIL=0
while IFS=, read -r unit age_hrs; do
  [ "$unit" = "unit" ] && continue
  if [ "$age_hrs" -gt 24 ]; then
    printf 'stale timer: %s (%sh)\n' "$unit" "$age_hrs" >&2
    FAIL=1
  fi
done
exit "$FAIL"