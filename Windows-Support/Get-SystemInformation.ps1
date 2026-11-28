
# Windows System Information Report
# Author: Ali Haider
# Description: Collect basic Windows system information

$ErrorActionPreference = "Stop"

try {
    $Computer = Get-CimInstance Win32_ComputerSystem
    $OS = Get-CimInstance Win32_OperatingSystem
    $Processor = Get-CimInstance Win32_Processor
    $Disk = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"

    $Report = [PSCustomObject]@{
        ComputerName = $Computer.Name
        Manufacturer = $Computer.Manufacturer
        Model        = $Computer.Model
        Username     = $Computer.UserName
        OS           = $OS.Caption
        Version      = $OS.Version
        Build        = $OS.BuildNumber
        RAM_GB       = [math]::Round($Computer.TotalPhysicalMemory / 1GB, 2)
        Processor    = $Processor.Name
        LastBoot     = $OS.LastBootUpTime
    }

    $ExportPath = Join-Path ([Environment]::GetFolderPath("Desktop")) `
        "Windows-System-Information.csv"

    $Report | Export-Csv -Path $ExportPath -NoTypeInformation -Encoding UTF8

    Write-Host "System information report generated!" -ForegroundColor Green
    Write-Host $ExportPath

    Write-Host "`nDisk Information:" -ForegroundColor Cyan

    $Disk | Select-Object DeviceID,
        @{Name="SizeGB";Expression={[math]::Round($_.Size / 1GB, 2)}},
        @{Name="FreeGB";Expression={[math]::Round($_.FreeSpace / 1GB, 2)}}
}
catch {
    Write-Error "Unable to generate system report: $_"
}
