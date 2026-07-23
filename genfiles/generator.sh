#!/bin/bash

generate() {
    BASE=$1
    DIRS=$2
    DIR_CHARS=$3
    FILES=$4
    FILE_PATTERN=$5
    SIZE=$6
    LOG_FILE=$7

    NAME_PART=${FILE_PATTERN%.*}
    EXT=${FILE_PATTERN#*.}
    DATE=$(date +"%d%m%y")

    mkdir -p "$BASE"
    : > "$LOG_FILE"

    for ((i=1; i<=DIRS; i++)); do

        check_disk

        DIR_NAME="$(build_name "$DIR_CHARS")_$DATE$i"
        DIR_PATH="$BASE/$DIR_NAME"

        mkdir "$DIR_PATH"
        log "$DIR_PATH" "folder" "$LOG_FILE"

        for ((j=1; j<=FILES; j++)); do

            check_disk

            FILE_NAME="$(build_name "$NAME_PART")_$DATE$j"
            FILE_PATH="$DIR_PATH/$FILE_NAME.$EXT"

            dd if=/dev/zero of="$FILE_PATH" bs=1024 count=${SIZE%kb} 2>/dev/null

            log "$FILE_PATH" "$SIZE" "$LOG_FILE"
        done
    done
}

build_name() {
    local chars=$1
    local name="$chars"

    while [ ${#name} -lt 4 ]; do
        name="$name${chars: -1}"
    done

    echo "$name"
}

check_disk() {
    FREE=$(df / | awk 'NR==2 {print $4}')
    if [ "$FREE" -lt 1048576 ]; then
        echo "Stopped: less than 1GB free space"
        exit 1
    fi
}

log() {
    echo "$1 | $(date '+%d.%m.%Y %H:%M:%S') | $2" >> "$3"
}