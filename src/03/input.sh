#!/bin/bash

if [ "$#" -ne "1" ]; then 
echo -e "The script must be run with 1 parameters."
exit 1
fi

if [[ "$1" =~ ^[^1-3]$ ]]; then
echo -e "Error. Parameter has values ​​from 1-3 "$1""
exit 1
fi