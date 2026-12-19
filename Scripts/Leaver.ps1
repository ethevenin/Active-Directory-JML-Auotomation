# LEAVER PROCESS
# Disables departing employees, removes department-group membership,
# and moves their accounts into the Disabled Users OU.

Import-Module ActiveDirectory

# Employees leaving the company
$Leavers = @(
    "Justice.Rosado",
    "Sergio.Medina",
    "Samy.Saint-Germain"
)

# Find the Disabled Users OU
$DomainDN = (Get-ADDomain).DistinguishedName
$DisabledOU = "OU=Disabled Users,$DomainDN"

foreach ($Username in $Leavers) {

    # Find employee
    $User = Get-ADUser -Identity $Username -ErrorAction Stop

    # Disable account
    Disable-ADAccount -Identity $User

    # Find department-group memberships
    $Groups = Get-ADPrincipalGroupMembership -Identity $User |
        Where-Object {
            $_.Name -in @("GG_Sales", "GG_Finance", "GG_IT")
        }

    # Remove department-group memberships
    foreach ($Group in $Groups) {
        Remove-ADGroupMember -Identity $Group -Members $User -Confirm:$false
    }

    # Move employee to Disabled Users OU
    Move-ADObject -Identity $User.DistinguishedName -TargetPath $DisabledOU

    Write-Host "$Username has been offboarded successfully!" -ForegroundColor Green
}

Write-Host "LEAVER PROCESS COMPLETED!" -ForegroundColor Cyan
