csv="./arrays_table.csv"

cat $csv

# parse list into 3 seperate arrays
column1=($(cut -d "," -f1 $csv))
column2=($(cut -d "," -f2 $csv))
column3=($(cut -d "," -f3 $csv))

echo "${column1[@]}"
length=($(cat $csv | wc -l))

columndiff=("column_diff")

for ((i=1;i < $length; i++)); do
    columndiff[$i]=$((column3[$i] - column2[$i]))
done

echo "${columndiff[@]}"

# combine new colummn with old table
# append column name to a text file
echo "${columndiff[0]}" > column4.txt

for ((i=1;i<$length; i++)); do
    echo "${columndiff[$i]}" >> column4.txt
done

# paste both old table and next table side by side and append it
paste -d "," $csv column4.txt > report.csv

report="./report.csv"
cat $report
