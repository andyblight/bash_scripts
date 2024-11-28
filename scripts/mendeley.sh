#!/bin/bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

cd $SCRIPT_DIR

filename=$(ls *.AppImage | sort -V | tail -n 1)
# echo $filename

if [[ -f "$filename" ]]
then
    ./$filename --no-sandbox
else
    echo "$filename not found"
fi
