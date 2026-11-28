
# Microsoft 365 Admin Toolkit

A PowerShell-based toolkit for simplifying Microsoft 365 administration and IT infrastructure management.

## Features

- Microsoft 365 user reporting
- Microsoft 365 license utilization reporting
- Exchange Online mailbox permissions reporting
- Entra ID administration
- CSV-based reporting and automation

## Repository Structure

```text
M365-Admin-Toolkit/
├── User-Management/
│   └── Export-M365Users.ps1
├── License-Management/
│   └── Export-LicenseReport.ps1
├── Exchange-Online/
│   └── Get-MailboxPermissions.ps1
├── README.md
└── LICENSE
```

## Requirements

- Windows PowerShell 5.1 or PowerShell 7
- Microsoft 365 administrative account
- Appropriate Microsoft Graph permissions
- Exchange Online administrative permissions

## Installation

Clone the repository:

```powershell
git clone https://github.com/alihaiderhaxhmigit/M365-Admin-Toolkit.git
```

Navigate to the project:

```powershell
cd M365-Admin-Toolkit
```

## Usage

Run the required script from PowerShell:

```powershell
.\User-Management\Export-M365Users.ps1
```

```powershell
.\License-Management\Export-LicenseReport.ps1
```

```powershell
.\Exchange-Online\Get-MailboxPermissions.ps1
```

## Technologies

- PowerShell
- Microsoft Graph PowerShell SDK
- Exchange Online PowerShell
- Microsoft Entra ID
- Microsoft 365

## Security Notice

- Never store passwords, access tokens or credentials in scripts.
- Use least-privilege permissions.
- Test scripts in a controlled environment before production use.
- Do not publish confidential organizational information.

## Author

Ali Haider
Cloud IT Admin

## License

This project is licensed under the MIT License.
