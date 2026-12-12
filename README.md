# Linux System Monitoring and Alerting Script

## Project Overview

This project is a Bash-based system monitoring and alerting script developed to monitor important Linux system resources.

It helps system administrators monitor disk usage, memory usage, CPU usage, and identify the top memory-consuming processes.

The script displays system health information and generates warning messages when resource usage reaches the defined threshold.

## Features

- Disk usage monitoring
- Memory usage monitoring
- CPU usage monitoring
- Warning alerts for high resource usage
- Display top 5 memory-consuming processes
- Date and time-based logging
- Automated system health report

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
├── system_monitor.sh
└── README.md
```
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
CPU Usage: 24%

========== TOP 5 MEMORY-CONSUMING PROCESSES ==========

System monitoring completed.
```

## Logging

The script stores monitoring messages with timestamps in the following log file:

`~/system_monitor.log`

## Author

Divya Sawant

## Purpose

This project was developed as part of DevOps practical learning to understand Linux administration, Bash scripting, system monitoring, and Git version control.
