#!/usr/bin/env sh
set -eu
FILE="${1:?manifest path required}"
printf '| Package | Checksum |\n'
printf '| --- | --- |\n'
awk 'NF >= 2 {
  printf "| %s | %s |\n", $1, $2
  fflush()
}' "$FILE"