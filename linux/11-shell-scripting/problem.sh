#!/bin/bash

#!/bin/bash

name=$1
age=$2

echo "Hello $name, you are $age years old"

if [[ $age -ge 18 ]]
then
  echo "You are eligible to vote"
else
  echo "You are not eligible to vote"
fi

