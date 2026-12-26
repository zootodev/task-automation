# Tasks Automation Using Bash Scripting

## Project Overview

This project demonstrates the practical use of Bash scripting to automate repetitive tasks and perform basic system monitoring in a Linux environment. It focuses on developing foundational scripting skills relevant to Linux administration and DevOps automation.

The project covers directory and file creation, system resource monitoring, reusable functions, input validation, error handling, defensive programming, and script interruption handling.

## Project Objectives

The objectives of this project are to:

- Automate directory and file creation using Bash scripts.
- Monitor system resources, including disk usage, memory usage, and running processes.
- Understand Bash functions, arguments, local variables, and external function libraries.
- Implement input validation and defensive programming techniques.
- Handle script interruptions and clean up temporary files automatically.
- Organise scripts, documentation, and screenshots into a structured project repository.

## Technologies and Tools

- **Bash:** Shell scripting and automation.
- **Ubuntu Linux:** Development and execution environment.
- **Windows Subsystem for Linux (WSL2):** Linux environment on Windows.
- **Git:** Version control.
- **GitHub:** Repository hosting and project submission.

## Repository Structure

```text
task-automation/
│
├── docs/
│   ├── dynamic-naming-20261225.txt
│   ├── dynamic-naming-20261226.txt
│   ├── project-info.txt
│   └── completion-checklist.md
│
├── screenshots/
│   └── (Execution screenshots and system outputs)
│
├── scripts/
│   ├── file-automation.sh
│   ├── function.sh
│   ├── system-health-log.sh
│   └── system-health.sh
│
└── README.md
```

## Task Implementations

### Task 1: Automate Directory and File Creation

**Script:** `scripts/file-automation.sh`

The first task involved developing an idempotent Bash script that automatically creates the required project directories and files.

The script checks whether directories and files already exist before creating them. It also uses timestamps to generate dynamically named files.

**Bash concepts and commands used:**

- `mkdir -p` – Creates directories, including nested directories.
- `touch` – Creates files.
- `echo` – Writes project information into a file.
- `if`, `else` – Implements conditional checks.
- `-d` and `-f` – Checks whether directories and files exist.
- `date +%Y%m%d` – Generates a date-based filename.

**Results achieved:**

- Required directories and files were created successfully.
- Repeated execution did not produce duplicate directories or unnecessary files.
- Existing files were detected correctly.
- Project information was written to `docs/project-info.txt`.
- Dynamically named files were generated using the current date.

### Task 2: Build a System Health Monitor

**Script:** `scripts/system-health.sh`

This task involved creating a Bash script that collects and displays basic system information. It monitors memory usage, disk usage, and the processes consuming the most CPU and memory.

The script compares resource usage against an 80% threshold and displays warning messages when usage is high.

**Bash commands and concepts used:**

- `df` – Retrieves disk usage information.
- `free` – Retrieves memory usage information.
- `ps` – Displays running processes.
- `awk`, `grep`, `head`, and `tr` – Extract and process command output.
- Command substitution – Stores command output in variables.
- Arithmetic expansion – Calculates memory usage percentages.
- Conditional statements – Compares resource usage against defined thresholds.
- `$?` – Retrieves command exit statuses.

**Results achieved:**

- Disk usage was successfully retrieved and evaluated.
- Memory usage was calculated and evaluated.
- CPU-intensive and memory-intensive processes were identified.
- Warning and normal-status messages were displayed based on resource usage.

### Task 3: Refactor Using Functions

**Files:** `scripts/system-health.sh` and `scripts/function.sh`

The third task involved improving code organisation by separating the system monitoring operations into reusable functions.

The functions were moved into an external function library and made available to the main system health script using `source`.

**Bash concepts used:**

- Function declaration and invocation.
- Positional parameters such as `$1` and `$2`.
- Local variables using `local`.
- External function libraries using `source`.
- Passing arguments between scripts and functions.

**Functions implemented:**

- `check_memory` – Calculates and evaluates memory usage.
- `check_disk` – Checks a supplied directory path and evaluates disk usage.
- `check_cpu_process` – Retrieves CPU process information.
- `check_memory_process` – Retrieves memory process information.

**Results achieved:**

- System monitoring operations were separated into reusable functions.
- Function arguments were used to pass directory paths.
- Local variables were used to prevent unnecessary variable conflicts.
- The main script successfully sourced and executed functions from the external library.

### Task 4: Implement Input Validation and Safety

**Files:** `scripts/system-health.sh`, `scripts/function.sh`, and `scripts/system-health-log.sh`.

This task focused on improving script reliability through defensive programming, input validation, error handling, and automatic cleanup.

**Defensive settings implemented:**

```bash
set -euo pipefail
```

- `set -e` – Exits when an unhandled command failure occurs.
- `set -u` – Treats references to unset variables as errors.
- `set -o pipefail` – Detects failures within command pipelines.

**Input validation and error handling:**

- Checks whether a required argument was supplied.
- Validates whether a supplied directory exists.
- Uses `return 1` to indicate failure within a function.
- Uses `exit 1` to terminate the main script when required input is missing.
- Uses exit statuses to distinguish successful and unsuccessful execution.

**Interruption handling and cleanup:**

The separate `system-health-log.sh` script demonstrates the use of Bash traps.

- `trap ... INT` – Handles interruption through Ctrl+C.
- `trap ... EXIT` – Executes cleanup when the script terminates.
- `rm` – Removes the temporary log file.

**Results achieved:**

- Missing arguments were rejected with exit status `1`.
- Invalid directory paths were rejected with exit status `1`.
- Valid directory paths completed successfully with exit status `0`.
- Temporary files were removed after normal execution.
- Temporary files were also removed when the script was interrupted using Ctrl+C.

### Task 5: Document and Organise

The final task focuses on structuring the repository into dedicated directories for scripts, documentation, and screenshots.

The project uses a root-level README to explain its objectives, implementation logic, Bash concepts, and results.

The `docs/` directory stores project information and supporting documentation, while `screenshots/` is reserved for visual evidence of script execution.

## Overall Learning Outcomes

By completing these tasks, I gained practical experience in:

- Writing and executing Bash scripts.
- Automating repetitive file and directory operations.
- Monitoring Linux system resources.
- Working with variables, command substitution, and conditional statements.
- Creating reusable functions and external function libraries.
- Validating user inputs and handling errors.
- Understanding exit codes and defensive programming.
- Using traps to handle script interruptions and temporary-file cleanup.
- Organising and documenting a structured software project.

## Author

**Ifeoluwani Olufunmilayo**
