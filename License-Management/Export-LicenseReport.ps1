
# Microsoft 365 License Report
# Author: Ali Haider

# Install Microsoft Graph module if required
Install-Module Microsoft.Graph.Identity.DirectoryManagement -Scope CurrentUser -Force

Import-Module Microsoft.Graph.Identity.DirectoryManagement

# Connect to Microsoft Graph
Connect-MgGraph -Scopes "User.Read.All", "Organization.Read.All"

# Get subscribed SKUs
$Licenses = Get-MgSubscribedSku -All

# Prepare license report
$Report = foreach ($License in $Licenses) {

    [PSCustomObject]@{
        LicenseName    = $License.SkuPartNumber
        Purchased      = $License.PrepaidUnits.Enabled
        Assigned       = $License.ConsumedUnits
        Available      = $License.PrepaidUnits.Enabled - $License.ConsumedUnits
        SubscriptionID = $License.SkuId
    }
}

# Export report
$ExportPath = Join-Path $HOME "Desktop\M365-License-Report.csv"

$Report | Export-Csv -Path $ExportPath -NoTypeInformation -Encoding UTF8

Write-Host "License report generated successfully!" -ForegroundColor Green
Write-Host $ExportPath

Disconnect-MgGraph
