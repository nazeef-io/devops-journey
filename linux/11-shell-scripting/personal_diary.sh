#!/bin/bash


mainu(){

	while true; do
	echo -e "\n===== Personal Diary Manager ====="
	echo "1. Add new Entry"
	echo "2. View All Entries"
	echo "Search Entries"
	echo "Delete Entries by Date"
	echo "Exit"
	echo "Choose an Option:"
	read choice 

	case $choice in
		1) addEntry;;
		2) viewEntries;;
		3) search Entries;;
		4) deleteEntry;;
		5) exit;;
	esac
done

}

addEntry(){

	echo "Enter Title"
	read title
	echo "Enter your diary entry (end with (Ctrl + D ):"
	entry=$(</dev/stdin)
	echo -e "\n ==== $(date) - $title ====" >> diary.txt
	echo "$entry" >> diary.txt
	echo "Entry added successfully"

}

viewEntries(){

	if [[ -f diary.txt ]]; then
		cat diary.txt
	else
		echo "No Diary entries found."
	fi
}

mainu

