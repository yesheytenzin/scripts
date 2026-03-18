#!/bin/sh

echo -n "yes or no: "
read answer

if [[ $answer == "yes" ]]
then 
    echo "response is yes"
elif [[ $answer == "no" ]]
then
	echo "answer is no"
else
    echo "response should be yes or no"
fi


