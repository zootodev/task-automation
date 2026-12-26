#!/bin/bash

# External Function Libraries Sourcing

check_memory () {
	local memory_used
	memory_used=$(free -m | awk 'NR==2{print $3}')
	local memory_total
	memory_total=$(free -m | awk 'NR==2{print $2}')
	local memory_percentage
	memory_percentage=$(((memory_used * 100) / memory_total))
	if [ "$memory_percentage" -ge 80 ]
	then
		echo "WARNING: Memory usage is high! ($memory_percentage%)"
	else
		echo "Memory usage is normal. ($memory_percentage%)"
	fi
}

check_disk () {
	local disk_usage
	if [ -d "$1" ]
	then
		disk_usage=$(df -h | grep "$1" | awk '{print $5}' | tr -d '%')
		echo "Path Exists and the Disk Usage is $disk_usage%"
		if [ "$disk_usage" -ge 80 ]
		then
			echo "WARNING: Disk usage is high!"
		elif [ "$disk_usage" -lt 80 ]
		then
			echo "Disk usage is normal."
		fi
	else
		echo "$1 Path doesn't exist"
		return 1
	fi
}

check_cpu_process (){
	local top_cpu_process
	top_cpu_process=$(ps aux --sort=-%cpu | head -n 2 | awk 'NR==2')
	local exit_code="$?"
	if [ "$exit_code" -eq 0 ]
	then
		echo "CPU information collected successfully."
		echo "Top CPU Process: $top_cpu_process"
	else
		echo "Exit Code: $exit_code (Failed to collect CPU information.)"
	fi
}

check_memory_process () {
	local top_memory_process
	top_memory_process=$(ps aux --sort=-%mem | head -n 2 | awk 'NR==2')
	local exit_code="$?"
	if [ "$exit_code" -eq 0 ]
	then 
		echo "Memory Information collected successfully" 
		echo "Top Memory Process: $top_memory_process"
	else
		echo "Exit Code: $exit_code (Failed to collect Memory Information)"
	fi
}
