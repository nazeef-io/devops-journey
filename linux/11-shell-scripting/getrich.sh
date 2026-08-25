#!/bin/bash

read -p "Enter your name:  " name

read -p "Enter your age: " age


cal=$((( $RANDOM % 15 ) + $age ))

echo "Hi $name, You will become a millionare at the age of $cal"
