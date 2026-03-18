#!/bin/bash

# load the sixth column which is accuracy
echo $(tail -7 synthetic_historical_fc_accuracy.tsv | cut -f6 ) > scratch.txt

week_fc=($(echo $(cat scratch.txt)))
for i in {0..6}; do
	echo ${week_fc[$i]}
done

for i in {0..6}; do
	if [[ ${week_fc[$i]} < 0 ]]; then
		week_fc[$i]=$(( (-1)* week_fc[$i]))
	fi
	echo ${week_fc[$i]}
done

minimum=${week_fc[1]}
maximux=${week_fc[1]}

for item in ${week_fc[@]}; do
	if [[ minimum > $item ]]; then
		minimum=$item
	fi
	if [[ maximux < $item ]]; then
		maximux=$item
	fi
done

echo "minimum ebssolute error = $minimum"
echo "maximux absolute error = $maximu "
