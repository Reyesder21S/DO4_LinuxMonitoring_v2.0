#!/bin/bash

source script.sh

if [ $# -ne 1 ]; then
echo "Error! Argument contains incorrect number of parameters."
exit 1
fi 

if [[ $1 =~ ^[^1-4]$ ]]; then
echo "Error! Arguments 1 to 4."
exit 1
fi

script $1