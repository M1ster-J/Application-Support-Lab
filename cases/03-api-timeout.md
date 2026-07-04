# Case 03: API Timeout

## Issue

Users report that customer search is slow and sometimes times out.

## What I Checked

- The app log for timeout messages
- Request records grouped by endpoint
- Average request duration by endpoint

## Evidence

- `evidence/app.log`
- `evidence/app_requests.csv`

## Check Used

`checks/timeout_check.sql`

## Result

`/customer/search` has repeated 30-second timeouts and much higher average duration than the other endpoints.

## Next Step

Escalate with the request IDs and timestamps, especially because the errors point to `customer-profile-api`.
