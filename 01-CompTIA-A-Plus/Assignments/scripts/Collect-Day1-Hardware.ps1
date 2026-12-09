# Day 1 - Windows 11 Hardware Passport Collector
# Run in Windows PowerShell. Saves a hardware report to your Desktop.
# Review the report and remove anything you do not want to publish.

$ErrorActionPreference = "Continue"
$Output = Join-Path ([Environment]::GetFolderPath("Desktop")) "day1_specs.txt"

"DAY 1 - HARDWARE PASSPORT" | Out-File -FilePath $Output -Encoding utf8
"Collected: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" | Out-File $Output -Append -Encoding utf8
"Computer: $env:COMPUTERNAME" | Out-File $Output -Append -Encoding utf8

"" | Out-File $Output -Append -Encoding utf8
"=== CPU ===" | Out-File $Output -Append -Encoding utf8
Get-CimInstance Win32_Processor | Select-Object Name, NumberOfCores, NumberOfLogicalProcessors | Format-List | Out-String | Out-File $Output -Append -Encoding utf8

"" | Out-File $Output -Append -Encoding utf8
"=== MEMORY ===" | Out-File $Output -Append -Encoding utf8
Get-CimInstance Win32_ComputerSystem | Select-Object @{Name="TotalRAM_GB";Expression={[math]::Round($_.TotalPhysicalMemory / 1GB, 2)}} | Format-List | Out-String | Out-File $Output -Append -Encoding utf8

"" | Out-File $Output -Append -Encoding utf8
"=== STORAGE ===" | Out-File $Output -Append -Encoding utf8
Get-PhysicalDisk | Select-Object FriendlyName, MediaType, @{Name="Size_GB";Expression={[math]::Round($_.Size / 1GB, 2)}} | Format-Table -AutoSize | Out-String | Out-File $Output -Append -Encoding utf8

"" | Out-File $Output -Append -Encoding utf8
"=== GPU ===" | Out-File $Output -Append -Encoding utf8
Get-CimInstance Win32_VideoController | Select-Object Name | Format-List | Out-String | Out-File $Output -Append -Encoding utf8

"" | Out-File $Output -Append -Encoding utf8
"=== MOTHERBOARD ===" | Out-File $Output -Append -Encoding utf8
Get-CimInstance Win32_BaseBoard | Select-Object Manufacturer, Product | Format-List | Out-String | Out-File $Output -Append -Encoding utf8

Write-Host "Hardware report saved to: $Output" -ForegroundColor Green
Write-Host "Open the file, review it, and share its contents for the next steps."
