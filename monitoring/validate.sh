#!/bin/bash

validate_mode() {

    if [ $# -ne 1 ]; then
        echo "Error: 1 parameter required"
        return 1
    fi

    if ! [[ $1 =~ ^[1-4]$ ]]; then
        echo "Error: parameter must be 1-4"
        return 1
    fi

    return 0
}