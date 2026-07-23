#!/bin/bash

. ./validate.sh
. ./generator.sh

LOG_FILE="creation.log"

START_TIME=$(date +%s)
START_HUMAN=$(date '+%d.%m.%Y %H:%M:%S')

validate_args "$@" || exit 1

generate "$@" "$LOG_FILE"

END_TIME=$(date +%s)
END_HUMAN=$(date '+%d.%m.%Y %H:%M:%S')
DURATION=$((END_TIME - START_TIME))

echo "Start: $START_HUMAN"
echo "End:   $END_HUMAN"
echo "Time:  ${DURATION} sec"

{
echo "Start: $START_HUMAN"
echo "End:   $END_HUMAN"
echo "Time:  ${DURATION} sec"
} >> "$LOG_FILE"