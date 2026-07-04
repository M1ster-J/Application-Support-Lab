# Case 01: Login Access Issue

## Issue

`j.smith` can sign in, but the support dashboard shows access denied.

## What I Checked

- The auth log for successful login and access denied messages
- The user account status
- The user's access groups

## Evidence

- `evidence/auth.log`
- `evidence/users.csv`
- `evidence/user_groups.csv`

## Check Used

`checks/access_check.sql`

## Result

The account is active, but `j.smith` is missing the `support_dashboard_users` group.

## Next Step

Request or restore the missing access group, then ask the user to sign out and sign back in.
