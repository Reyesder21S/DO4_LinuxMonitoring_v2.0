#!/bin/bash

if [ $# != 0 ]; then
echo -e "The script must be run with 0 parameters."
exit 1
fi

rm -rf index.html
touch index.html
goaccess ../04/*.log --log-format=COMBINED > index.html