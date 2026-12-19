# Active Directory JML Project Screenshots

These screenshots document the Joiner-Mover-Leaver (JML) workflow in a Windows Server Active Directory lab (`etenterprise.com`), automated with PowerShell.

## Joiner

1. Joiner script: creates the 10 users, sets the department attribute, and assigns each user to their department security group (GG_Sales, GG_Finance, GG_IT).
   ![image alt](https://github.com/user-attachments/assets/4e8ef11e-aa0c-456e-a0b0-b6c5debfe342)


2. Users container in Active Directory Users and Computers showing all newly created accounts.
   ![image alt](https://github.com/user-attachments/assets/45a72edf-125b-4a20-bf4e-16ab0d6778d9)

3. Joiner membership verification for IT: `Get-ADGroupMember GG_IT` lists Samy Saint-Germain, Gerry Laporte, and Jaylohn Brown.
    ![image alt](https://github.com/ethevenin/Active-Directory-JML-Auotomation/blob/c763020cb92108fbe11834c997ad03db4f69f208/4.png)

4. Joiner membership verification for Finance: Alex Orelhomme is a member of Domain Users and GG_Finance.
   ![image alt](https://github.com/ethevenin/Active-Directory-JML-Auotomation/blob/c763020cb92108fbe11834c997ad03db4f69f208/3.png)

## Mover

5. Mover script: removes each user from their old department group, adds them to the new one, and updates the Department attribute.
   ![image alt](https://github.com/ethevenin/Active-Directory-JML-Auotomation/blob/c763020cb92108fbe11834c997ad03db4f69f208/5.png)
6. Mover process output: all 10 users moved between departments, ending with "MOVER PROCESS COMPLETED!".
   ![image alt](https://github.com/ethevenin/Active-Directory-JML-Auotomation/blob/c763020cb92108fbe11834c997ad03db4f69f208/6.png)
7. Mover membership verification: Sergio Medina is now in GG_IT (moved from Finance).
   ![image alt](https://github.com/ethevenin/Active-Directory-JML-Auotomation/blob/c763020cb92108fbe11834c997ad03db4f69f208/7.png)

## Leaver

8. Creation of the Disabled Users OU with accidental-deletion protection enabled.
   ![image alt](https://github.com/ethevenin/Active-Directory-JML-Auotomation/blob/c763020cb92108fbe11834c997ad03db4f69f208/8.png)
9. Leaver script: disables the account, removes department group memberships, and moves the user to the Disabled Users OU.
   ![image alt](https://github.com/ethevenin/Active-Directory-JML-Auotomation/blob/c763020cb92108fbe11834c997ad03db4f69f208/9.png)
10. Leaver process completion: all three leavers offboarded, and `Get-ADUser` confirms `Enabled` is `False`.
    ![image alt](https://github.com/ethevenin/Active-Directory-JML-Auotomation/blob/c763020cb92108fbe11834c997ad03db4f69f208/10.png)
11. Disabled-account verification: `Get-ADUser` against the Disabled Users OU shows Justice Rosado, Sergio Medina, and Samy Saint-Germain, all with `Enabled: False`.
    ![image alt](https://github.com/ethevenin/Active-Directory-JML-Auotomation/blob/c763020cb92108fbe11834c997ad03db4f69f208/12.png)
12. Disabled Users OU in Active Directory Users and Computers showing the three offboarded accounts.
    ![image alt](https://github.com/ethevenin/Active-Directory-JML-Auotomation/blob/c763020cb92108fbe11834c997ad03db4f69f208/13.png)
13. Leaver group-membership verification: Samy Saint-Germain is only a member of the default Domain Users group.
    ![image alt](https://github.com/ethevenin/Active-Directory-JML-Auotomation/blob/c763020cb92108fbe11834c997ad03db4f69f208/14.png)

---

These are screenshots from a local learning lab, not a production deployment. The lab uses a shared test password; do not reuse it in real environments.
