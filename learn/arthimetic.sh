#!/bin/bash

echo -n "enter num1: "
read -r num1

echo -n "enter num2: "
read -r num2

product=$(($num1*$num2))
sum=$(($num1+$num2))

if [[ $product -lt $sum ]]
then
    echo "product is less than sum"
elif [[ $product -gt $sum ]]
then
    echo "product is greater than sum"
elif [[ $product -eq $sum ]]
then    
    echo "sum and product are equal"
else
    echo "none"
fi
