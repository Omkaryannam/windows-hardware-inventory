# Windows Hardware Inventory Report

A PowerShell script that records a Windows PC's basic hardware details.

## What it collects
Model, OS, CPU, RAM, and disk type, size and health.

## How to run
powershell -ExecutionPolicy Bypass -File .\Get-HardwareReport.ps1

The report is saved as hardware-report.txt.

## Sample output
The included report uses dummy data to avoid publishing real device details.

## What I learned## What I learned
- I learned what the main parts of a computer do: the CPU processes instructions, RAM holds work in progress, and the SSD stores files permanently.
- I learned how the CPU, RAM and SSD work together, and why unsaved work is lost when the power goes off (RAM is temporary).
- I learned to check a PC's specs using `msinfo32` (opened with Win + R) and Task Manager, and to automate this with a PowerShell script.
