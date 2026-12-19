# Active Directory JML Project Screenshots

These screenshots document the Joiner-Mover-Leaver (JML) workflow in a Windows Server Active Directory lab (`etenterprise.com`), automated with PowerShell.

## Joiner

1. Joiner script: creates the 10 users, sets the department attribute, and assigns each user to their department security group (GG_Sales, GG_Finance, GG_IT).
   ![Joiner script](screenshots/01-joiner-script.png)
2. Users container in Active Directory Users and Computers showing all newly created accounts.
   ![Users container](screenshots/02-users-container.png)
3. Joiner membership verification for IT: `Get-ADGroupMember GG_IT` lists Samy Saint-Germain, Gerry Laporte, and Jaylohn Brown.
   ![GG_IT members](screenshots/03-joiner-gg-it-members.png)
4. Joiner membership verification for Finance: Alex Orelhomme is a member of Domain Users and GG_Finance.
   ![Alex Orelhomme group membership](screenshots/04-joiner-alex-gg-finance.png)

## Mover

5. Mover script: removes each user from their old department group, adds them to the new one, and updates the Department attribute.
   ![Mover script](screenshots/05-mover-script.png)
6. Mover process output: all 10 users moved between departments, ending with "MOVER PROCESS COMPLETED!".
   ![Mover output](screenshots/06-mover-output.png)
7. Mover membership verification: Sergio Medina is now in GG_IT (moved from Finance).
   ![Sergio Medina group membership](screenshots/07-mover-sergio-gg-it.png)

## Leaver

8. Creation of the Disabled Users OU with accidental-deletion protection enabled.
   ![Disabled Users OU creation](screenshots/08-create-disabled-users-ou.png)
9. Leaver script: disables the account, removes department group memberships, and moves the user to the Disabled Users OU.
   ![Leaver script](screenshots/09-leaver-script.png)
10. Leaver process completion: all three leavers offboarded, and `Get-ADUser` confirms `Enabled` is `False`.
    ![Leaver completion](screenshots/10-leaver-completion.png)
11. Disabled-account verification: `Get-ADUser` against the Disabled Users OU shows Justice Rosado, Sergio Medina, and Samy Saint-Germain, all with `Enabled: False`.
    ![Disabled account verification](screenshots/11-disabled-accounts-verification.png)
12. Disabled Users OU in Active Directory Users and Computers showing the three offboarded accounts.
    ![Disabled Users OU](screenshots/12-disabled-users-ou.png)
13. Leaver group-membership verification: Samy Saint-Germain is only a member of the default Domain Users group.
    ![Leaver group membership](screenshots/13-leaver-group-membership.png)

---

These are screenshots from a local learning lab, not a production deployment. The lab uses a shared test password; do not reuse it in real environments.
