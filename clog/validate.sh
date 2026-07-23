#!/bin/bash

validate_args() {

    if [ $# -ne 3 ]; then
        echo "Error: 3 parameters required"
        return 1
    fi

    [[ $1 =~ ^[a-zA-Z]{1,7}$ ]] || {
        echo "Error: invalid folder chars"
        return 1
    }

    [[ $2 =~ ^[a-zA-Z]{1,7}\.[a-zA-Z]{1,3}$ ]] || {
        echo "Error: invalid file pattern"
        return 1
    }

    [[ $3 =~ ^[0-9]+Mb$ ]] || {
        echo "Error: size must be in Mb"
        return 1
    }

    size=${3%Mb}
    if [ "$size" -le 0 ] || [ "$size" -gt 100 ]; then
        echo "Error: size must be 1–100Mb"
        return 1
    fi

    return 0
}