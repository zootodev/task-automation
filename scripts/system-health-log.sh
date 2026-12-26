#!/bin/bash

set -euo pipefail

temp_log="./system-health-temp.log"
touch "$temp_log"

trap 'rm "$temp_log"; echo "Temporary file cleaned up!"' EXIT
echo "System health logging started..."
trap 'echo "System health logging interrupted!"; exit' INT
read -p "Waiting for User's Input: " input
