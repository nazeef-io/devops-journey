#!/bin/bash



#Declere array and access the item using index


<<comment
indexarr=("Nazeef" "Khan" "Yasir" "Namr")

echo "The index value is: {indexarr[3]}"

comment

#Declare array and access using key value paires:



declare -A myarr

myarr=( [name]=Nazeef [age]=22 )
echo "The namme is :${myarr[name]} and the age is: ${myarr[age]}"



