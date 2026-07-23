#!/bin/bash

. ./validate.sh
. ./parser.sh

validate_mode "$1" || exit 1

case "$1" in
    1) sort_by_status ;;
    2) unique_ips ;;
    3) error_requests ;;
    4) error_ips ;;
esac