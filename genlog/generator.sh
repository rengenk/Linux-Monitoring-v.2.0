#!/bin/bash

. ./utils.sh

generate_logs() {

    START_DATE=$(date -d "4 days ago" +"%Y-%m-%d")

    for ((d=0; d<5; d++)); do

        CURRENT_DAY=$(date -d "$START_DATE + $d day" +"%Y-%m-%d")
        LOG_FILE="nginx_log_$((d+1)).log"

        : > "$LOG_FILE"

        RECORDS=$((RANDOM % 901 + 100))

        current_time=$(date -d "$CURRENT_DAY 00:00:00" +%s)

        for ((i=0; i<RECORDS; i++)); do

            ip=$(gen_ip)
            status=$(gen_status)
            method=$(gen_method)
            url=$(gen_url)
            agent=$(gen_agent)

            increment=$((RANDOM % 300))
            current_time=$((current_time + increment))

            time_formatted=$(date -d "@$current_time" +"%d/%b/%Y:%H:%M:%S %z")

            echo "$ip - - [$time_formatted] \"$method $url HTTP/1.1\" $status $((RANDOM%5000+200)) \"$agent\"" >> "$LOG_FILE"

        done

    done
}