
# Microsoft 365 User Export
# Author: Ali Haider
# Description: Export Microsoft 365 users to CSV

$ErrorActionPreference = "Stop"

try {
    # Install Graph module if missing
    if (-not (Get-Module -ListAvailable -Name Microsoft.Graph.Users)) {
        Install-Module Microsoft.Graph.Users -Scope CurrentUser -Force
    }

    Import-Module Microsoft.Graph.Users

    # Connect to Microsoft Graph
    Connect-MgGraph -Scopes "User.Read.All"

    # Retrieve users
    $Users = Get-MgUser -All -Property `
        DisplayName, UserPrincipalName, JobTitle, Department, AccountEnabled

    # Prepare report
    $Report = $Users | Select-Object `
        DisplayName,
        UserPrincipalName,
        JobTitle,
        Department,
        AccountEnabled

    # Export CSV to Desktop
    $ExportPath = Join-Path ([Environment]::GetFolderPath("Desktop")) `
        "M365-Users-Report.csv"

    $Report | Export-Csv -Path $ExportPath `
        -NoTypeInformation -Encoding UTF8

    Write-Host "Report exported successfully: $ExportPath" `
        -ForegroundColor Green
}
catch {
    Write-Error "Failed to generate report: $_"
}
finally {
    Disconnect-MgGraph -ErrorAction SilentlyContinue
}
