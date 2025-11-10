#!/usr/bin/env bash
# logparser.sh: parse web server access log
# Usage: ./logparser.sh <access.log>

set -euo pipefail

if [ $# -ne 1 ]; then
  echo "Використання: $0 <access.log>"
  exit 1
fi

logfile="$1"
if [ ! -f "$logfile" ]; then
  echo "Помилка: файл '$logfile' не знайдено."
  exit 1
fi

unique_ips=$(awk '{print $1}' "$logfile" | sort -u | wc -l)

resource=$(awk '
  {
    for(i=1;i<=NF;i++){
      if ($i ~ /^"GET$/ || $i ~ /^"POST$/){
        path=$(i+1)
        gsub(/"/,"",path)
        print path
      }
    }
  }' "$logfile" | sort | uniq -c | sort -nr | head -1 | awk '{print $2}')

echo "Кількість унікальних IP: $unique_ips"
echo "Найпопулярніший ресурс: $resource"

