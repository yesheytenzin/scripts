#!/bin/bash

# download weather data
# ?T is for no fancy output
city=Casablanca
curl wttr.in/$city?T --output weather_report

# extract temperate current
# -s for silent mode - no progress output
# grep -m 1 '°.' - searches for 1st line containing temp
# grep -Eo -e '-?[[:digit:]].*' extracts just the temp
# -? is for temp can be -ve or +ve
# [[:digit:]] -- is for number
# .* every thing after the number
# -E → extended regex
# -o → print only matching part
# -e → pattern

obs_temp=$(curl -s wttr.in/$city?T | grep -m 1 '°.' | grep -Eo -e '-?[[:digit:]].*')
echo "The current Temperature of $city: $obs_temp"

# temp forcat for tomorrow noon
fc_temp=$(curl -s wttr.in/$city?T | head -23 | tail -1 | grep '°.'| cut -d 'C' -f2 | grep -Eo -e '-?[[:digit:]].*' )
echo "tomorrow noon temp is $fc_temp"

# store cur day,month and year in shell variable
TZ='Morocco/Casablanca'

# use of $() which is a command attribute
day=$(TZ='Morocco/Casablanca' date -u +%d)
month=$(TZ='Morocco/Casablanca' date +%m)
year=$(TZ='Morocco/Casablanca' date +%Y)

record=$(echo -e "$year\t$month\t$day\t$obs_temp\t$fc_temp C")
echo "$record" >> rc_poc.log

