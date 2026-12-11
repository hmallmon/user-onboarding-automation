param (
    [string]$CsvPath = ".\sample-users.csv",
    [string]$LogFolder = ".\logs"
)

if (-not (Test-Path $CsvPath)) {
    Write-Error "Input file not found at $CsvPath"
    exit
}

$Users = Import-Csv -Path $CsvPath
$ProcessedUsers = @{}
$AuditLog = @()
$Timestamp = Get-Date -Format "yyyyMMdd-HHmmss"

$DepartmentGroups = @{
    "IT"        = "SG-IT-Support; DL-All-Staff"
    "Finance"   = "SG-Finance-Core; DL-All-Staff"
    "Marketing" = "SG-Marketing-Media; DL-All-Staff"
}

foreach ($User in $Users) {
    $Username = ($User.FirstName.Substring(0,1) + $User.LastName).ToLower()
    $Email = "$($User.FirstName.ToLower()).$($User.LastName.ToLower())@company.local"

    if ($ProcessedUsers.ContainsKey($Username)) {
        $Status = "Skipped - Duplicate User"
        $Groups = "None"
        Write-Warning "Duplicate detected: $Username ($Email) skipped."
    } else {
        $ProcessedUsers[$Username] = $true
        $Status = "Provisioned"
        $Groups = if ($DepartmentGroups.ContainsKey($User.Department)) { $DepartmentGroups[$User.Department] } else { "DL-All-Staff" }
        Write-Host "Provisioned: $Username | Email: $Email | Groups: $Groups" -ForegroundColor Green
    }

    $AuditLog += [PSCustomObject]@{
        Timestamp  = (Get-Date -Format "yyyy-MM-dd HH:mm:ss")
        FullName   = "$($User.FirstName) $($User.LastName)"
        Username   = $Username
        Email      = $Email
        Department = $User.Department
        Groups     = $Groups
        Status     = $Status
    }
}

$LogFile = Join-Path -Path $LogFolder -ChildPath "onboarding-audit-$Timestamp.csv"
$AuditLog | Export-Csv -Path $LogFile -NoTypeInformation
Write-Host "`nAudit log saved to: $LogFile" -ForegroundColor Cyan