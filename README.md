# IT Automation & Diagnostics Toolkit

A collection of PowerShell and Bash utilities developed to automate
common file management, network troubleshooting, and system
administration tasks.

These utilities were developed as personal projects to expand my
scripting, automation, and technical troubleshooting experience.

## Available Tools

### Condense (condense.ps1)

An interactive PowerShell utility for organizing desktop files
based on their file extensions.

Features:
- Automatic desktop directory detection
- User-defined destination folders
- Automatic directory creation
- Duplicate filename protection
- Exception handling
- Repeated file organization operations

### NetworkDiag (NetworkDiag.ps1)

An interactive network diagnostic utility developed using
PowerShell and .NET networking classes.

Features:
- ICMP connectivity testing
- DNS resolution
- TCP port connectivity testing
- Configurable TCP connection timeouts
- Input validation and exception handling
- Timestamped diagnostic report generation
- Configurable report storage locations

### System Health Check (health.sh)

A lightweight Bash utility for displaying basic Linux system
health information.

Features:
- Current user and system date
- System uptime
- Disk utilization reporting
- Basic process counting
- Disk utilization warning threshold

## Usage

### PowerShell

Run the desired script from a PowerShell terminal:

```powershell
.\condense.ps1
.\NetworkDiag.ps1
```

### Linux

Run the health check from a Bash terminal:

```bash
bash health.sh
```

## Development Considerations

The initial PowerShell utilities were developed with legacy
Windows PowerShell environments in mind due to workplace
software constraints.

Exact minimum version compatibility has not been established.

## Version 1.0

The current implementations represent the initial development
stage of each utility. Known limitations and opportunities for
improvement will be addressed incrementally in future versions.

## Planned Improvements

### Condense
- Improved file extension normalization
- Preview and confirmation options
- File operation summaries

### NetworkDiag
- Additional network diagnostic capabilities
- Noninteractive execution
- Structured report formats
- Improved diagnostic messages

### System Health Check
- Improved metric accuracy and formatting
- System-wide process counting
- CPU and memory utilization reporting
- Service health monitoring

## Technologies

- PowerShell
- Bash
- .NET networking classes
- Windows
- Linux
- Git and GitHub

## Project Status

Initial implementations complete. Further development planned.
