#!/bin/bash

validate_mode() {
    if [ $# -ne 1 ]; then
        echo "Error: 1 parameter required"
        return 1
    fi

    if ! [[ $1 =~ ^[123]$ ]]; then
        echo "Error: parameter must be 1, 2 or 3"
        return 1
    fi

    return 0
}