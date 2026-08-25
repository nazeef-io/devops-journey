myvar="Hi, it's me nazeef a devOps Engineer"

length=${#myvar}

echo "The total length of string is: $length"


echo "This is upper case letter: ${myvar^^}"
echo "This is lower case letter: ${myvar,,}"


newValue=${myvar/nazeef/namar}
echo "The new value is : $newValue"


echo "After slice : ${myvar:12:7}"
