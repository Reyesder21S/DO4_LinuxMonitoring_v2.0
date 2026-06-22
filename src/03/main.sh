#!/bin/bash

source input.sh

delete_fo_or_fi() {
    if [[ -d "$1" || -f "$1" ]]; then 
    rm -rf "$1"
    fi
}

start_script() {
    if [ $1 -eq 1 ]; then
    echo "Specify the absolute path of the file:"
    read -r logs
    while IFS= read -r line; do
    if ! [[ $line =~ .*SIZE:.* ]]; then
    path=$(echo "$line" | awk '{print $2}' | sed 's/.$//')
    delete_fo_or_fi "$path"
    fi
    done < "$logs"

   elif [ $1 -eq 2 ]; then
    echo "Enter the start time (YYYY-MM-DD HH:MM): "
    read -r start_time
    echo "Enter the end time (YYYY-MM-DD HH:MM): "
    read -r end_time

    start_time_find=$(date -d "$start_time" +"%Y-%m-%d %H:%M")
    end_time_find=$(date -d "$end_time" +"%Y-%m-%d %H:%M")

    find /home/reyesder/DO4/02/* \( -type f -o -type d \) \
            -newermt "$start_time_find" \
            ! -newermt "$end_time_find" \
            -exec rm -rfv {} \;

    elif [ $1 -eq 3 ]; then
    echo "Input search pattern"
    read pattern
    letters=$(echo "${pattern%_*}" | sed 's/\S/&+/g')
    date=${pattern#*_}
    pattern="${letters}_${date}"
    for var in $(find /home/reyesder/DO4/02/| grep -E "$pattern")
    do
        rm -rf $var
    done
else
    echo "ERROR: unsupported argument type"
fi

    rm -rf /home/reyesder/DO4/02/report.log
}
start_script "$1"