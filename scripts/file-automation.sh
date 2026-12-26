#!/bin/bash

# Automate Directory and File Creation

dir="."
timestamp="$(date +%Y%m%d)"

if [ -d "$dir"/docs ]
then
	echo "The docs directory already exists"
else
	mkdir -p "$dir"/docs
	echo "The docs directory has just been created"
fi

if [ -f "$dir"/docs/project-info.txt ]
then 
	echo "Project Information file already exists"
else 
	touch "$dir"/docs/project-info.txt
	echo "Project Information file has just been created"
fi

if [ -f "$dir"/docs/dynamic-naming-"$timestamp".txt ]
then
	echo "Dynamic naming file already exists"
else
	touch "$dir"/docs/dynamic-naming-"$timestamp".txt
	echo "Dynamic naming file has just been created"
fi

if [ -d "$dir"/screenshots ] && [ -d "$dir"/scripts ]
then
	echo "Both Screenshots and Scripts directories already exist"
else
	mkdir -p "$dir"/{screenshots,scripts}
	echo "Missing directories (Screenshots and Scripts) has just been created"
fi

echo "1. Project name: Tasks Automation Using Bash Scripting
2. Project Description: This project is a beginner-focused introduction to Bash scripting, the foundational skill for DevOps automation in Linux-based environments.
3. Creation Date: $timestamp" > "$dir"/docs/project-info.txt
