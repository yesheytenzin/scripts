#!/bin/bash

echo -n "enter num 1: "
read -r num1

echo -n "enter num 2: "
read -r num2

product=$(($num1*$num2))
sum=$(($num1+$num2))

echo "product: $product"
echo "sum: $sum"

if [[ $sum -gt $product ]]; then
    echo "sum is greater than product"
elif [[ $sum -lt $product ]]; then
    echo "product is  greater than sum"
else
    echo "error check again"
fi
