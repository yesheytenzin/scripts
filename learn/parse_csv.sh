#!/bin/sh

csv="./arrays_table.csv"

# parse column into three arrays

column1=($(cut -d "," -f1 $csv))
column2=($(cut -d "," -f2 $csv))
column3=($(cut -d "," -f3 $csv))

# print arrays column

echo "${column1[@]}"

