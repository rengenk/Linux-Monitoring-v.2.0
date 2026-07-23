#!/bin/bash

validate_args() {
    if [ $# -ne 6 ]; then
        echo "Error: exactly 6 parameters required"
        return 1
    fi

    [[ "$1" = /* ]] || { echo "Error: path must be absolute"; return 1; }

    [[ $2 =~ ^[0-9]+$ ]] || { echo "Error: folder count must be number"; return 1; }

    [[ $3 =~ ^[a-zA-Z]{1,7}$ ]] || { echo "Error: invalid folder chars"; return 1; }

    [[ $4 =~ ^[0-9]+$ ]] || { echo "Error: file count must be number"; return 1; }

    [[ $5 =~ ^[a-zA-Z]{1,7}\.[a-zA-Z]{1,3}$ ]] || { echo "Error: invalid file pattern"; return 1; }

    [[ $6 =~ ^[0-9]+kb$ ]] || { echo "Error: size must be in kb"; return 1; }

    size=${6%kb}
    (( size <= 100 )) || { echo "Error: max size is 100kb"; return 1; }

    return 0
}