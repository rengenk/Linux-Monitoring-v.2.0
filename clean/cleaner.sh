#!/bin/bash

. ./utils.sh

LOG_FILE="../02/creation.log"

clean_by_log() {

    if [ ! -f "$LOG_FILE" ]; then
        echo "Error: log file not found"
        exit 1
    fi

    while read -r line; do
        path=$(echo "$line" | awk -F '|' '{print $1}' | xargs)
        delete_path "$path"
    done < "$LOG_FILE"
}

clean_by_time() {

    read -p "Enter start time (YYYY-MM-DD HH:MM): " start
    read -p "Enter end time (YYYY-MM-DD HH:MM): " end

    start_ts=$(date -d "$start" +%s 2>/dev/null)
    end_ts=$(date -d "$end" +%s 2>/dev/null)

    if [ -z "$start_ts" ] || [ -z "$end_ts" ]; then
        echo "Error: invalid date format"
        exit 1
    fi

    echo "Cleaning..."

    find / \( -type f -o -type d \) \
        -regextype posix-extended \
        -regex '.*_[0-9]{6}.*' \
        -newermt "$start" ! -newermt "$end" \
        2>/dev/null | while read path; do

        if [[ "$path" != *"/bin/"* && "$path" != *"/sbin/"* ]]; then
            delete_path "$path"
        fi
    done
}

clean_by_mask() {

    read -p "Enter mask (e.g. az_010126): " mask

    if [ -z "$mask" ]; then
        echo "Error: mask cannot be empty"
        exit 1
    fi

    echo "Cleaning..."

    find / -name "*${mask}*" 2>/dev/null | while read path; do
        delete_path "$path"
    done
}