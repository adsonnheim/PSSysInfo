# System Summary

$OSName = Get-ComputerInfo | Select-Object -ExpandProperty OsName
$OSVersion = Get-ComputerInfo | Select-Object -ExpandProperty OSVersion

$Processor = Get-ComputerInfo -Property CsProcessors
$TotalRAM = Get-ComputerInfo | Select-Object -ExpandProperty OsTotalVisibleMemorySize
$AvailableRAM = Get-ComputerInfo | Select-Object -ExpandProperty OsFreePhysicalMemory

Write-Host "System Summary:" -ForegroundColor White -BackgroundColor Blue

Write-Host "Computer Name:" $env:COMPUTERNAME
Write-Host "User:" $env:USERNAME
Write-Host "Operating System:" $OSName
Write-Host "Operating System Version:" $OSVersion
Write-Host "Uptime: " -NoNewline

$TimeVals = @('Days', 'Hours', 'Minutes', 'Seconds')
$counter = 0

ForEach($TimeVal in $TimeVals) {
    $CurrentTimeVal = Get-Uptime | Select-Object -ExpandProperty $TimeVal
    Write-Host $CurrentTimeVal $TimeVals[$counter] "" -NoNewline
    $counter++
}

Write-Host "`n"

# Hardware

Write-Host "Hardware Info:" -ForegroundColor White -BackgroundColor Green

Write-Host "CPU Name:" $Processor.CsProcessors.Name
Write-Host "Number of Cores:" $Processor.CsProcessors.NumberOfCores
Write-Host "Total RAM:" ([Math]::Round(($TotalRAM / ([Math]::Pow(2, 20))), 2)) "GB"
Write-Host "Available RAM:" ([Math]::Round(($AvailableRAM / ([Math]::Pow(2, 20))), 2)) "GB"

Write-Host "`n"
# Network

Write-Host "Network Info:" -ForegroundColor White -BackgroundColor Cyan