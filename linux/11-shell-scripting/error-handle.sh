#!/bin/bash

create_directory(){

	mkdir demo

}

if ! create_directory; then
	echo "This is exited as the directory already exits"
	exit 1


fi 
echo "This should not work because the code is interepted"



