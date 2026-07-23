#!/bin/bash

delete_path() {
    if [ -e "$1" ]; then
        rm -rf "$1" 2>/dev/null
        echo "Deleted: $1"
    fi
}