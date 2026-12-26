#!/bin/bash

set -euo pipefail

source "./function.sh"

# A System Health Monitor

if [ "$#" -ge 1 ]
then
	check_disk "$1"
else
	echo "ERROR: No argument was passed"
	exit 1
fi

check_cpu_process
check_memory_process
check_memory
