#!/bin/bash

source input.sh

START_TIME_NANOSEC=$(date +%s%N)
START_TIME=$(date +%H:%M:%S)

generate_name() {
    chars_in_name=$2
    index_arr=$(($1%${#chars_in_name}))
    repetition=$(($1/${#chars_in_name}))
    new_name=""
    
    for (( j = 0; j < ${#chars_in_name}; j++ )); do
        local simb=${chars_in_name:$j:1}
        new_name=${new_name}${simb}
        
        if [ "$j" -eq "$index_arr" ]; then 
            for ((k = 0; k <= ${repetition}; k++)); do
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
    
    for (( k = 0; k < ((RANDOM%10)); k++ )); do
        if [ $(memcheck) -eq 1 ]; then
            echo "Memory is full"
            exit 1
        fi
        
        new_fi=$(generate_name $k ${array_fi[0]})"_"$(date +"%d%m%y").${array_fi[1]}
        touch "$dir/$new_fo/$new_fi"
        fallocate -l $file_size "$dir/$new_fo/$new_fi"
        echo "PATH: $dir/$new_fo/$new_fi, DATE: $(date +"%d:%m:%y")", NAME: $new_fi, SIZE: $file_size >> report.log
    done
}

memcheck() {
    avail=$(df -h | grep "/$" | awk '{print $4}')
    error="0"
    
    if [[ "${avail: -1}" =~ ^G$ ]]; then
        avail="$(echo "$avail" | sed 's/.$//')"
        if (( $(echo "$avail < 1" | bc -l) )); then
            error="1"
        fi
    else 
        error="1"
    fi
    
    echo "$error"
}

END_TIME=$(date +%H:%M:%S)
END_TIME_NANOSEC=$(date +%s%N)
DIFF_TIME_NANOSEC=$((END_TIME_NANOSEC - START_TIME_NANOSEC))
DIFF_TIME_SEC=$((DIFF_TIME_NANOSEC / 1000000000))
DIFF_TIME_MS=$(( (DIFF_TIME_NANOSEC % 1000000000) / 1000000 ))

echo "Время начала: $START_TIME"
echo "Время окончания: $END_TIME"
echo "Общее время работы: ${DIFF_TIME_SEC}.${DIFF_TIME_MS} секунд"
echo "Время начала: $START_TIME" >> report.log
echo "Время окончания: $END_TIME" >> report.log
echo "Общее время работы: ${DIFF_TIME_SEC}.${DIFF_TIME_MS} секунд" >> report.log