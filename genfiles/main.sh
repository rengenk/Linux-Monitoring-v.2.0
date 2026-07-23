#!/bin/bash

. ./validate.sh
. ./generator.sh

LOG_FILE="create.log"

validate_args "$@" || exit 1

generate "$@" "$LOG_FILE"