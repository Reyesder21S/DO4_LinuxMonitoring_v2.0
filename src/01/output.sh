#!/bin/bash

source input.sh

generate_name() {
    index=$1
    chars_in_name=$2
    new_name=""
    
    simbs_array=($(echo "$chars_in_name" | grep -o .))
    
    index_arr=$((index % ${#chars_in_name}))
    repetition=$((index / ${#chars_in_name}))
    
    for (( j = 0; j < ${#chars_in_name}; j++ )); do
        simb="${simbs_array[j]}"
        new_name="${new_name}${simb}"
        
        if [ "$j" -eq "$index_arr" ]; then 
            for ((k = 0; k <= repetition; k++)); do
                new_name="${new_name}${simb}"
            done
        fi
    done
    
    echo "$new_name"
}

create_folders() { 
    new_fo=$(generate_name $i $folders_names)
    new_fo+="_"$(date +"%d%m%y")
    mkdir $dir/$new_fo
    echo "PATH: $dir/$new_fo, DATE: $(date +"%d:%m:%y")", NAME: $new_fo >> report.log
    for (( k = 0; k < $files_num; k++ )); do
    if [ $(memcheck) -eq 1 ]; then
    echo "Memory is full"
    exit 1
    fi
    new_fi=$(generate_name $k ${array_fi[0]})"_"$(date +"%d%m%y").${array_fi[1]}
    touch "$dir/$new_fo/$new_fi"
    truncate -s +$file_size "$dir/$new_fo/$new_fi"
    echo "PATH: $dir/$new_fo/$new_fi, DATE: $(date +"%d:%m:%y")", NAME: $new_fi, SIZE: $file_size >> report.log
    done
}

memcheck() {
    avail=`df -h | grep "/$" | awk '{print $4}'`
    error="0"
    if [[ "${avail: -1}" =~ ^G$ ]]; then
    avail="$(echo "$avail" | sed 's/.$//')"
        if (( $(echo "$avail <= 1" | bc -l) )); then
        error="1"
        fi
    else 
    error="1"
    fi
    echo "$error"
}