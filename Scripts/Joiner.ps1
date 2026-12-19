# JOINER PROCESS
# Creates new employees in Active Directory and adds them to department groups.

Import-Module ActiveDirectory

# Employee information
$Users = @(
    @{First="Justice"; Last="Rosado"; Dept="Sales"},
    @{First="Sergio"; Last="Medina"; Dept="Finance"},
    @{First="Samy"; Last="Saint-Germain"; Dept="IT"},
    @{First="Micah"; Last="Mcdaniel"; Dept="Sales"},
    @{First="Gerry"; Last="Laporte"; Dept="IT"},
    @{First="Jose"; Last="Vasquez"; Dept="Sales"},
    @{First="Jaydon"; Last="Louis"; Dept="Finance"},
    @{First="Keenroy"; Last="Augustine"; Dept="Sales"},
    @{First="Jaylohn"; Last="Brown"; Dept="IT"},
    @{First="Alex"; Last="Orelhomme"; Dept="Finance"}
)

# Enter a lab password securely when prompted
$Password = Read-Host "Enter the temporary password for the new lab accounts" -AsSecureString

foreach ($User in $Users) {

    # Build username and department group
    $Username = "$($User.First).$($User.Last)".ToLower()
    $Group = "GG_$($User.Dept)"

    # Create the Active Directory user
    New-ADUser -Name "$($User.First) $($User.Last)" `
        -GivenName $User.First `
        -Surname $User.Last `
        -SamAccountName $Username `
        -UserPrincipalName "$Username@etenterprise.com" `
        -Department $User.Dept `
        -Path "CN=Users,$((Get-ADDomain).DistinguishedName)" `
        -AccountPassword $Password `
        -Enabled $true `
        -ChangePasswordAtLogon $false

    # Add the user to their department group
    Add-ADGroupMember -Identity $Group -Members $Username

    Write-Host "$Username created and added to $Group" -ForegroundColor Green
}

Write-Host "JOINER PROCESS COMPLETED!" -ForegroundColor Cyan
