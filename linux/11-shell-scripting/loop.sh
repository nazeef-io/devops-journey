#!/bin/bash

<<task
create a voting system for elegibility criteria
task


read -p "What is your age: " age 
read -p "What is your country: " country

if [[ $age -ge 18 ]] && [[ $country == "Pakistan" ]]; then
	echo "You can vote!"

else 
	echo "you can't vote!"
fi

