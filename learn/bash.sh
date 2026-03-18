#!/bin/bash

echo -n "enter y for yes and n for no: "
read -r response

if [[ "$response" == "y" ]]; then
    echo "yes response"
elif [[ "$response" == "n" ]]; then
    echo "no response"
else
    echo "neither yes nor no"
fi
