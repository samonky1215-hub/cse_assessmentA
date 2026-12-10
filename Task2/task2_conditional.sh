#!/bin/bash

read -p "Enter a filename: " file1
cat "$file1"

size1=$(stat -c%s "file1")

read -p "Enter the second filename: " file2 
cat "$file2"

size2=$(stat -c%s "file2")

if [[ -f "$file1" && -f "$file2" ]]; then
	if [ $size1 -gt $size2 ]; then 
		echo "$file1 is greater than $file2 "

	elif [ $size1 -lt $size2 ]; then 
		echo "$file2 is larger than $file1"

	else
		echo "both files are the same size"
	fi
else
	echo "The files doesnt exist"
fi


