#!/bin/bash


<<message
The program is responsible to calculate the grade of student
message

student_name=$1
student_marks=$2

echo "Student: $student_name"
echo "Marks: $student_marks"

if [[ $student_marks -ge 90 ]];then 
	echo "Grade: A"
elif [[ $student_marks -ge 75 ]]; then 
	echo "Grade: B"
elif [[ $student_marks -ge 50 ]]; then 
	echo "Grade: C"
else 
	echo "Grade: Fail"
fi

