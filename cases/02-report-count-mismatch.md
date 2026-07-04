# Case 02: Report Count Mismatch

## Issue

The scheduled report shows 139 completed work items, but the dashboard shows 142.

## What I Checked

- The report job log
- The report cutoff time
- Completed work items before and after the cutoff

## Evidence

- `evidence/job-runner.log`
- `evidence/work_items.csv`

## Check Used

`checks/report_reconciliation.sql`

## Result

139 items were completed before the report cutoff. Three more items were completed shortly after the report ran, which explains the dashboard count of 142.

## Next Step

Tell the user the report is a point-in-time snapshot and the dashboard shows newer data.
