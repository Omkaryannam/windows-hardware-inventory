$cs  = Get-CimInstance Win32_ComputerSystem
$cpu = Get-CimInstance Win32_Processor
$os  = Get-CimInstance Win32_OperatingSystem

$report = @(
    "HARDWARE INVENTORY REPORT"
    "Date: $(Get-Date -Format 'yyyy-MM-dd')"
    "Model: $($cs.Manufacturer) $($cs.Model)"
    "OS: $($os.Caption)"
    "CPU: $($cpu.Name)"
    "Cores / Threads: $($cpu.NumberOfCores) / $($cpu.NumberOfLogicalProcessors)"
    "Usable RAM (GB): $([math]::Round($cs.TotalPhysicalMemory / 1GB, 1))"
    ""
    "DISKS"
    Get-PhysicalDisk |
        Format-Table FriendlyName, MediaType, HealthStatus,
            @{n='SizeGB'; e={[math]::Round($_.Size / 1GB)}} -AutoSize |
        Out-String
)

$report | Out-File "hardware-report.txt"
Write-Host "Report saved to hardware-report.txt"