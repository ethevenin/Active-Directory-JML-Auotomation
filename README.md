# Active Directory Joiner-Mover-Leaver (JML) Automation

## Project overview

This project demonstrates a basic employee identity lifecycle in **Windows Server Active Directory** using **PowerShell**.

It simulates three common Identity and Access Management (IAM) processes:

- **Joiner:** Create new employee accounts and add them to the correct department security group.
- **Mover:** Change an employee's department by removing the old department group and adding the new one.
- **Leaver:** Disable departing employees, remove their department-group access, and move their accounts into a Disabled Users organizational unit.

The project was built in an isolated Windows Server 2022 lab environment using Active Directory Domain Services (AD DS) and the ActiveDirectory PowerShell module.

## Lab environment

- Windows Server 2022
- Active Directory Domain Services
- Active Directory Users and Computers
- PowerShell
- VirtualBox
- Example domain: `enterprise.com`
- UPN suffix used by the lab: `etenterprise.com`

## Active Directory groups

The scripts expect these department security groups to exist:

- `GG_Sales`
- `GG_Finance`
- `GG_IT`

The Joiner script creates users in the default Users container. The Leaver script moves departing accounts into an organizational unit named **Disabled Users**.

## Repository structure

```text
Active-Directory-JML-Auotomation/
├── README.md
└── Scripts/
    ├── Joiner.ps1
    ├── Mover.ps1
    └── Leaver.ps1
```

## How to run the scripts

Run PowerShell as an account with permission to create and manage Active Directory users and groups. The ActiveDirectory module must be installed and the computer must be able to contact the domain controller.

1. Create the department groups listed above.
2. Run `Scripts/Joiner.ps1` to create the sample employees.
3. Run `Scripts/Mover.ps1` to simulate department changes.
4. Create the **Disabled Users** OU if it does not already exist.
5. Run `Scripts/Leaver.ps1` to simulate employee offboarding.

Review each script before running it. The sample scripts are designed for this lab and should be adapted and tested before use in any real environment.

## Verification examples

Check whether an account is enabled:

```powershell
Get-ADUser -Identity "Justice.Rosado" -Properties Enabled |
    Select-Object Name, Enabled
```

List users in the Disabled Users OU:

```powershell
Get-ADUser -SearchBase "OU=Disabled Users,$((Get-ADDomain).DistinguishedName)" -Filter *
```

Check department group membership:

```powershell
Get-ADGroupMember GG_Sales
Get-ADGroupMember GG_Finance
Get-ADGroupMember GG_IT
```

## Security notes

- The Joiner script prompts for a password securely when it runs. Do not commit real passwords, password lists, API keys, or other secrets to GitHub.
- Use a unique, strong password for each account in a real environment. The lab password used during testing should never be reused.
- These scripts are educational examples, not production-ready identity-management automation. Production workflows should include validation, logging, approval controls, error handling, and least-privilege permissions.

## What I learned

- Creating and managing Active Directory user accounts with PowerShell.
- Using security groups to assign department-based access.
- Updating user department attributes and group memberships during a mover process.
- Disabling accounts and removing access during offboarding.
- Organizing disabled accounts in a dedicated OU.
- Verifying account status and group membership with Active Directory PowerShell commands.

## Screenshots

Screenshots of the lab setup, script execution, and verification results can be added to a `Screenshots/` folder and linked here as the project documentation is expanded.
