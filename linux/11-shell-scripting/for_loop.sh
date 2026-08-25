#!/bin/bash

FILE=/home/ubuntu/shell-scripting/day1/names.txt


for name in $(cat $FILE) 
do
	echo "Name is $name"
done
