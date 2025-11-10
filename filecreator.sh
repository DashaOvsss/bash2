#!/usr/bin/env bash
# filecreator.sh: create 25 zero-byte files with incremental numbering
# Usage: ./filecreator.sh <prefix>

set -euo pipefail

if [ $# -ne 1 ]; then
  echo "Використання: $0 <prefix>"
  exit 1
fi

prefix="$1"

max=0
shopt -s nullglob
for f in ${prefix}[0-9]*; do
  if [[ $(basename "$f") =~ ^${prefix}([0-9]+)$ ]]; then
    num=${BASH_REMATCH[1]}
    num=$((10#$num))
    if (( num > max )); then
      max=$num
    fi
  fi
done

start=$((max + 1))
end=$((start + 25 - 1))

for ((i = start; i <= end; i++)); do
  touch "${prefix}${i}"
done

echo "Створено файли: ${prefix}${start} ... ${prefix}${end}"

