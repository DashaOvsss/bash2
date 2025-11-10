#!/usr/bin/env bash
# batchrename.sh: rename file extensions in a directory
# Usage: ./batchrename.sh <directory> <old_ext> <new_ext>

set -euo pipefail

if [ $# -ne 3 ]; then
  echo "Використання: $0 <directory> <old_ext> <new_ext>"
  exit 1
fi

dir="$1"
old_ext="$2"
new_ext="$3"

if [ ! -d "$dir" ]; then
  echo "Помилка: '$dir' не існує або не є каталогом."
  exit 1
fi

shopt -s nullglob
pattern="$dir"/*."$old_ext"

count=0
for filepath in $pattern; do
  base="$(basename "$filepath")"
  dirpath="$(dirname "$filepath")"
  name="${base%.*}"
  newname="$dirpath/$name.$new_ext"
  mv -- "$filepath" "$newname"
  echo "Переіменовую $filepath на $newname"
  count=$((count+1))
done

if [ $count -eq 0 ]; then
  echo "Файлів з розширенням '$old_ext' в '$dir' не знайдено."
fi
