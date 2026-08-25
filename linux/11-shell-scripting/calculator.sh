#!/bin/bash


<<message 
The calculator script user can write two digit for different operations

message


total=$(( $1 + $2 ))
calculate_sum(){

echo "The total sum is: $total"

}

calculate_sum
