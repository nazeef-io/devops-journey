#!/bin/bash


path="/home/ubuntu/shell-scripts/notes.txt"

if [[ ! -f $path ]] then
	echo "The file doesn't exist"
	exit 1

fi

count=$(wc -l $path)

echo "The total lines is : $count"
