#!/bin/bash

check_disk() {
    FREE=$(df / | awk 'NR==2 {print $4}')
    if [ "$FREE" -lt 1048576 ]; then
        echo "Stopped: less than 1GB free"
        exit 0
    fi
}

log() {
    echo "$1 | $(date '+%d.%m.%Y %H:%M:%S') | $2" >> "$3"
}

generate_name() {
    local chars=$1
    local extra=$2

    local name="$chars"

    while [ ${#name} -lt $(( ${#chars} + extra )) ]; do
        name+="${chars: -1}"
    done

    while [ ${#name} -lt 5 ]; do
        name+="${chars: -1}"
    done

    echo "$name"
}

generate_path() {
    local base="/"
    local depth=$((RANDOM % 3 + 1))

    for ((i=0; i<depth; i++)); do
        dirs=($(ls "$base" 2>/dev/null | grep -vE 'bin|sbin'))
        [ ${#dirs[@]} -eq 0 ] && break

        next=${dirs[$RANDOM % ${#dirs[@]}]}
        base="$base/$next"
    done

    echo "$base"
}