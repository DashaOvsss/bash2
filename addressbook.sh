#!/usr/bin/env bash
# addressbook - simple address book

set -euo pipefail
DB="${HOME}/.addressbook_db"
[ -f "$DB" ] || touch "$DB"

cmd="${1:-}"

case "$cmd" in
  new)
    [ $# -eq 3 ] || { echo "Використання: $0 new \"<name>\" <email>"; exit 1; }
    echo -e "$2\t$3" >> "$DB"
    ;;
  list)
    [ -s "$DB" ] || { echo "Адресна книга порожня"; exit 0; }
    column -t -s $'\t' "$DB"
    ;;
  remove)
    [ $# -eq 2 ] || { echo "Використання: $0 remove \"<name>\""; exit 1; }
    grep -v -F "$2" "$DB" > "$DB.tmp" && mv "$DB.tmp" "$DB"
    ;;
  clear)
    > "$DB"
    ;;
  lookup)
    [ $# -eq 2 ] || { echo "Використання: $0 lookup \"<name>\""; exit 1; }
    grep -F "$2" "$DB" || echo "Нічого не знайдено"
    ;;
  *)
    echo "Використання: $0 {new|list|remove|clear|lookup}"
    exit 1
    ;;
esac
