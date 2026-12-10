#!/bin/bash

echo "Please write three numbers:"

read item1 item2 item3

list=("$item1 $item2 $item3")

for item in $list; do
	echo "$item"
	sleep 1
done 

