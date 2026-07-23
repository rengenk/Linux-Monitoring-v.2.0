#!/bin/bash

LOGS=$(ls ../04/nginx_log_*.log 2>/dev/null)

if [ -z "$LOGS" ]; then
    echo "Error: no nginx logs found"
    exit 1
fi

# 1. Все записи, отсортированные по коду ответа
sort_by_status() {
    awk '{print $0}' $LOGS | sort -k9
}

# 2. Уникальные IP
unique_ips() {
    awk '{print $1}' $LOGS | sort | uniq
}

# 3. Ошибочные запросы (4xx, 5xx)
error_requests() {
    awk '$9 ~ /^[45][0-9][0-9]$/ {print $0}' $LOGS
}

# 4. Уникальные IP среди ошибок
error_ips() {
    awk '$9 ~ /^[45][0-9][0-9]$/ {print $1}' $LOGS | sort | uniq
}