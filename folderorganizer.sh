#!/usr/bin/env bash
# folderorganizer.sh: move files into subdirectories by extension
# Usage: ./folderorganizer.sh <directory>

set -euo pipefail

if [ $# -ne 1 ]; then
  echo "Використання: $0 <directory>"
  exit 1
fi

dir="$1"
if [ ! -d "$dir" ]; then
  echo "Помилка: '$dir' не існує або не є каталогом."
  exit 1
fi

shopt -s nullglob
for filepath in "$dir"/*; do
  [ -f "$filepath" ] || continue
  filename="$(basename "$filepath")"
  if [[ "$filename" != *.* ]]; then
    ext="noext"
  else
    ext="${filename##*.}"
    ext="${ext,,}"
  fi
  mkdir -p "$dir/$ext"
  mv -- "$filepath" "$dir/$ext/"
  echo "Переміщую $filename до $ext/"
done
