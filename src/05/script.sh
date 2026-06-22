#!/bin/bash

script() {
    if [ "$1" -eq "1" ]; then
    awk '{print ($9, $0)}' "../04/log_file_5.log" | sort -n
    elif [ "$1" -eq "2" ]; then
    awk '{print ($1)}' "../04/log_file_5.log" | sort -u
    elif [ "$1" -eq "3" ]; then
    awk '($9>=400 && $9 <= 503) {print}' "../04/log_file_5.log"
    elif [ "$1" -eq "4" ]; then
    awk '($9>=400 && $9 <= 503) {print($1)}' "../04/log_file_5.log" | sort -u
    fi
}