
user-onboarding-automation

A self-contained PowerShell automation tool that streamlines new hire provisioning from an HR CSV intake sheet, validates user data, assigns role-based department groups, and generates timestamped audit logs.

Overview

Manual user onboarding is repetitive and prone to typos, duplicate accounts, and inconsistent group permissions. This script simulates an enterprise help desk provisioning workflow on a standalone Windows machine—eliminating the need for a live Active Directory domain controller while demonstrating real-world identity and access management (IAM) logic.

Key Features

• Automated CSV Ingestion: Parses structured HR intake files (sample-users.csv) with standardized YYYY-MM-DD start dates.
• Identity Standardization: Automatically generates consistent lowercase usernames (first.last) and corporate email addresses.
• Duplicate Prevention: Checks existing records before provisioning to prevent conflicting accounts.
• Role-Based Access Control (RBAC): Maps each new hire to default security and distribution groups based on their department.
• Audit Logging: Outputs timestamped CSV execution logs to /logs for compliance tracking and troubleshooting.

Project Structure

## Project Structure
```text
user-onboarding-automation/
├── invoke-useronboarding.ps1   # Main provisioning and validation script
├── sample-users.csv            # Sample HR intake data
├── readme.md                   # Project documentation
├── .gitignore                  # Excludes generated local logs from version control
├── logs/                       # Timestamped audit logs (ignored by Git)
└── screenshots/                # Execution and audit output previews
```

Prerequisites

• Windows 10 / Windows 11 with PowerShell 5.1 or PowerShell 7+
• Execution policy configured to run local scripts (Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser)

Usage

1. Clone the repository and navigate to the project directory:powershell
git clone https://github.com/hmallmon/user-onboarding-automation.git
cd user-onboarding-automation

2. Review or customize sample-users.csv using ISO date formatting (YYYY-MM-DD):csv
FirstName,LastName,Department,Title,StartDate
Jordan,Taylor,IT,Help Desk Technician,2026-12-15
Alex,Rivera,Finance,Staff Accountant,2026-12-16

3. Run the onboarding script:powershell
.\invoke-useronboarding.ps1 -CsvPath .\sample-users.csv

4. Inspect the terminal summary and review the generated audit report inside the logs/ folder.

Screenshots


PowerShell Execution & Duplicate Handling


Generated CSV Audit Log


Future Enhancements

• Integrate with Active Directory (New-ADUser) or Microsoft Graph API for live Entra ID / Microsoft 365 provisioning.
• Add automated welcome email notifications via SMTP or Microsoft Graph.
• Implement a -WhatIf dry-run switch for pre-flight validation.
