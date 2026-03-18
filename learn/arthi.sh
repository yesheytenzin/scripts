#!/bin/sh

echo -n "enter first number: "
read num1

echo -n "enter second number: "
read num2

sum=$((num1 + num2))
product=$((num1 * num2))

echo "sum: $sum"
echo "product: $product"
if (( sum > product ))
then
    echo "sum is greater than product"
elif (( sum < product ))
then
    echo "product is greater than sum"
else
    echo "same value"
fi
