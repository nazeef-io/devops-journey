#!/bin/bash




a=12


until [[ $a -le 1 ]]
do 
	echo $a
let a--
done
