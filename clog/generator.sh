#!/bin/bash

. ./utils.sh

generate() {

    DIR_CHARS=$1
    FILE_PATTERN=$2
    SIZE_MB=$3
    LOG_FILE=$4

    NAME_PART=${FILE_PATTERN%.*}
    EXT=${FILE_PATTERN#*.}
    SIZE=${SIZE_MB%Mb}

    DATE=$(date +"%d%m%y")

    : > "$LOG_FILE"

    FOLDER_TOTAL=$((RANDOM % 100 + 1))

    for ((i=1; i<=FOLDER_TOTAL; i++)); do

        check_disk

        BASE_PATH=$(generate_path)

        DIR_NAME="$(generate_name "$DIR_CHARS" "$i")_$DATE"
        FULL_DIR="$BASE_PATH/$DIR_NAME"

        while [ -d "$FULL_DIR" ]; do
            FULL_DIR="${FULL_DIR}_$RANDOM"
        done

        mkdir -p "$FULL_DIR" 2>/dev/null || continue
        log "$FULL_DIR" "folder" "$LOG_FILE"

        FILE_COUNT=$((RANDOM % 10 + 1))

        for ((j=1; j<=FILE_COUNT; j++)); do

            check_disk

            FILE_NAME="$(generate_name "$NAME_PART" "$j")_$DATE"
            FULL_FILE="$FULL_DIR/$FILE_NAME.$EXT"

            while [ -f "$FULL_FILE" ]; do
                FULL_FILE="${FULL_FILE%.$EXT}_$RANDOM.$EXT"
            done

            dd if=/dev/zero of="$FULL_FILE" bs=1M count=$SIZE 2>/dev/null

            log "$FULL_FILE" "$SIZE_MB" "$LOG_FILE"
        done
    done
}