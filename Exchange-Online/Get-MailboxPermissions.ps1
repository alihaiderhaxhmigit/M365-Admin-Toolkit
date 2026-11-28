
# Exchange Online Mailbox Permissions Report
# Author: Ali Haider
# Description: Export Full Access, Send As and Send on Behalf permissions

$ErrorActionPreference = "Stop"

try {
    # Install Exchange Online module if missing
    if (-not (Get-Module -ListAvailable -Name ExchangeOnlineManagement)) {
        Install-Module ExchangeOnlineManagement -Scope CurrentUser -Force
    }

    Import-Module ExchangeOnlineManagement

    # Connect to Exchange Online
    Connect-ExchangeOnline

    $Results = [System.Collections.Generic.List[object]]::new()

    # Get all user mailboxes
    $Mailboxes = Get-Mailbox -RecipientTypeDetails UserMailbox,SharedMailbox -ResultSize Unlimited

    foreach ($Mailbox in $Mailboxes) {

        # Full Access permissions
        $FullAccess = Get-MailboxPermission -Identity $Mailbox.Identity

        foreach ($Permission in $FullAccess) {
            if (-not $Permission.IsInherited -and
                $Permission.User.ToString() -notmatch "NT AUTHORITY\\SELF" -and
                "FullAccess" -in $Permission.AccessRights) {

                $Results.Add([PSCustomObject]@{
                    Mailbox     = $Mailbox.PrimarySmtpAddress
                    User        = $Permission.User
                    Permission  = "Full Access"
                })
            }
        }

        # Send As permissions
        $SendAs = Get-RecipientPermission -Identity $Mailbox.Identity

        foreach ($Permission in $SendAs) {
            if ($Permission.Trustee -ne "NT AUTHORITY\SELF" -and
                "SendAs" -in $Permission.AccessRights) {

                $Results.Add([PSCustomObject]@{
                    Mailbox     = $Mailbox.PrimarySmtpAddress
                    User        = $Permission.Trustee
                    Permission  = "Send As"
                })
            }
        }

        # Send on Behalf permissions
        foreach ($Delegate in $Mailbox.GrantSendOnBehalfTo) {
            $Results.Add([PSCustomObject]@{
                Mailbox     = $Mailbox.PrimarySmtpAddress
                User        = $Delegate
                Permission  = "Send on Behalf"
            })
        }
    }

    # Export report
    $ExportPath = Join-Path ([Environment]::GetFolderPath("Desktop")) `
        "Exchange-Mailbox-Permissions.csv"

    $Results | Export-Csv -Path $ExportPath -NoTypeInformation -Encoding UTF8

    Write-Host "Mailbox permissions report generated!" -ForegroundColor Green
    Write-Host $ExportPath
}
catch {
    Write-Error "Report generation failed: $_"
}
finally {
    Disconnect-ExchangeOnline -Confirm:$false -ErrorAction SilentlyContinue
}
