# MOVER PROCESS
# Changes employee department group membership and Department attribute.

Import-Module ActiveDirectory

# Employee department changes
$Users = @(
    @{First="Justice"; Last="Rosado"; OldDept="Sales"; NewDept="Finance"},
    @{First="Sergio"; Last="Medina"; OldDept="Finance"; NewDept="IT"},
    @{First="Samy"; Last="Saint-Germain"; OldDept="IT"; NewDept="Sales"},
    @{First="Micah"; Last="Mcdaniel"; OldDept="Sales"; NewDept="Finance"},
    @{First="Gerry"; Last="Laporte"; OldDept="IT"; NewDept="Sales"},
    @{First="Jose"; Last="Vasquez"; OldDept="Sales"; NewDept="Finance"},
    @{First="Jaydon"; Last="Louis"; OldDept="Finance"; NewDept="IT"},
    @{First="Keenroy"; Last="Augustine"; OldDept="Sales"; NewDept="Finance"},
    @{First="Jaylohn"; Last="Brown"; OldDept="IT"; NewDept="Sales"},
    @{First="Alex"; Last="Orelhomme"; OldDept="Finance"; NewDept="IT"}
)

foreach ($User in $Users) {

    $Username = "$($User.First).$($User.Last)".ToLower()
    $OldGroup = "GG_$($User.OldDept)"
    $NewGroup = "GG_$($User.NewDept)"

    # Find employee
    $ADUser = Get-ADUser -Identity $Username -ErrorAction Stop

    # Remove old department access
    Remove-ADGroupMember -Identity $OldGroup -Members $ADUser -Confirm:$false

    # Add new department access
    Add-ADGroupMember -Identity $NewGroup -Members $ADUser

    # Update department attribute
    Set-ADUser -Identity $ADUser -Department $User.NewDept

    Write-Host "$Username moved from $($User.OldDept) to $($User.NewDept)" -ForegroundColor Green
}

Write-Host "MOVER PROCESS COMPLETED!" -ForegroundColor Cyan
