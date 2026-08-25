#!/bin/bash



FILE="/home/ubuntu/shell-scripts/task.txt"
touch $FILE

addTask(){
	read -p "Enter task" task
	echo "$task" >> "$FILE"
	echo "Task added!"
}


showTask(){

	if [[  -s $FILE ]]; then
		echo "Your task"
		cat $FILE
	else
		echo "Task not found"
	fi

}


while true;
do
	echo "======================="
	echo "    Todo list menu      "
	echo "======================="
	echo "1) Add task"
	echo "2) Show Task"
	echo "3) Remove Task"
	echo "4) Mark as Completed"
	echo "5) Exit"
	read -p "Choose an optoin [ 1-5]" choice


	case $choice in
		1) addTask ;;
		2) showTask ;;
		3) removeTask ;;
		4) completedTask ;;
		5) exit ;;

	esac



done

