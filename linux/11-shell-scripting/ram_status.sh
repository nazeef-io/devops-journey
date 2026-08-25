#!/bin/bash


FU=$(df -H | egrep -v "tempfs|Filesystem" | grep "nvme0n1p1" | awk '{print $5}' | tr -d %)

TO="smartk559@gmail.com"
if [[ $FU -ge 20 ]]
then
	echo "Warning, disk space is low - $FU %" | mail -s "Disk space alert!" $TO
else
	echo "All good"
fi

