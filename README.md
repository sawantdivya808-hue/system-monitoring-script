# Linux System Monitoring and Alerting Script

## Project Overview

This project is a Bash-based system monitoring and alerting script developed to monitor important Linux system resources.

It helps system administrators monitor disk usage, memory usage, CPU usage, and identify the top memory-consuming processes.

The script displays system health information and generates warning messages when resource usage reaches the defined threshold. It also stores monitoring results in a log file with date and time.

## Features

- Disk usage monitoring
- Memory usage monitoring
- CPU usage monitoring
- Warning alerts for high resource usage
- Display top 5 memory-consuming processes
- Date and time-based logging
- Automated system health report
- Separate logs directory for monitoring records
- Git ignore configuration to exclude log and temporary files

## Monitoring Thresholds

| Resource | Threshold |
|---|---:|
| Disk Usage | 80% |
| Memory Usage | 80% |
| CPU Usage | 80% |

## Technologies Used

- Linux (Ubuntu)
- Bash Shell Scripting
- Git
- GitHub
- Linux Commands: `df`, `free`, `top`, `ps`, `awk`

## Project Structure

```text
system-monitoring-script/
│
├── logs/
│   └── .gitkeep
│
├── .gitignore
├── system_monitor.sh
└── README.md
```

## Logging

The script automatically stores monitoring results in:

`logs/system_monitor.log`

Each log entry includes the date, time, and monitoring result.

Log files are excluded from Git tracking using `.gitignore`.

## How to Run

### 1. Clone the Repository

```bash
git clone https://github.com/sawantdivya808-hue/system-monitoring-script.git
```

### 2. Navigate to the Project Directory

```bash
cd system-monitoring-script
```

### 3. Give Execute Permission

```bash
chmod +x system_monitor.sh
```

### 4. Run the Script

```bash
./system_monitor.sh
```

## Sample Output

```text
======================================
       SYSTEM MONITORING REPORT
======================================

========== DISK MONITORING ==========
Disk Usage: 75%

========== MEMORY MONITORING ==========
Memory Usage: 5%

========== CPU MONITORING ==========
CPU Usage: 19%

========== TOP 5 MEMORY-CONSUMING PROCESSES ==========

System monitoring completed.
```

## Author

Divya Sawant

## Project Purpose

This project was developed as part of DevOps practical learning to understand Linux administration, Bash scripting, system monitoring, logging, and Git version control.
