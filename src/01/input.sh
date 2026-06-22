#!/bin/bash

dir=$1
folders_num=$2
folders_names=$3
files_num=$4
files_names=$5
file_size=$6

IFS='.' read -a array_fi <<< $files_names

if [ "$#" -ne "6" ]; then 
echo -e "Error. The script must be run with 6 parameters."
exit 1
fi

if ! [ -d "$dir" ]; then
echo -e "Error. Invalid directory name: "$dir""
exit 1
fi 

dir=`realpath $dir`

if [[ "$folders_num" =~ [^0-9]+ ]]; then
echo -e "Error. Parameter is not a number: "$folders_num""
exit 1
fi 


if [ ${#folders_names} -gt "7" ]; then
echo -e "Error. Line more than 7 characters: "${#folders_names}""
exit 1
fi

if [[ "$folders_names" =~ [^a-zA-Z]+ ]]; then
echo -e "Error. Parameter contains invalid characters: "$folders_names""
exit 1
fi



if [[ "$files_num" =~ [^0-9]+ ]]; then
echo -e "Error. Parameter is not a number: "$folders_num""
exit 1
fi 



if [[ ! "$files_names" =~ ^[a-zA-Z]{1,7}\.[a-zA-Z]{1,3}$ ]] ; then
echo -e "Error. Invalid parameters: "$files_names""
exit 1
fi



if [[ ! "$file_size" =~ ^^[1-9][0-9]?kb$|^100kb$ ]] ; then
echo -e "Error. Invalid parameters: "$file_size""
exit 1
else
file_size=${file_size%?}
fi