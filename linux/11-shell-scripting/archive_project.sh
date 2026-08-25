#!/bin/bash
#$Revision:0.0.1$


#Variables
Path=/home/ubuntu/shell-scripts/archive
DAYS=10
Depth=1
RUN=0


#check if the directory is not exist

if [[ -d $Path ]] 
then
	echo "Directory doesn't exist $Path"
	exit 1
fi

if [[ ! -d $Path/archive ]]
then
	mkdir $Path/archive
fi

#Find the file above 20MB



for i in `find $Path  -maxdepth $Depth -type  f -size  +20M`

do

	if [[ $RUN -eq 0 ]]
	then
		gzip $i || exit 1
	fi



done

