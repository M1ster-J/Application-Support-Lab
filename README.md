# Application Support Troubleshooting Lab

I built this to practice working through application issues, checking the evidence, and explaining what happened clearly.

This repo has three small support cases:

1. A login/access issue
2. A report count mismatch
3. An API timeout

Each case includes the issue, the evidence, the check I ran, and the result.

The goal is not to build a full app. The goal is to show the troubleshooting process: slow down, check the logs/data, run a simple check, and explain the finding.

## Cases

- `cases/01-login-access-issue.md`
- `cases/02-report-count-mismatch.md`
- `cases/03-api-timeout.md`

## Evidence

The `evidence/` folder has fake logs and CSV files used by the checks.

## Run The Checks

Parse the logs:

```bash
python3 checks/parse_logs.py
```

Run the SQL checks:

```bash
sqlite3 < checks/access_check.sql
sqlite3 < checks/report_reconciliation.sql
sqlite3 < checks/timeout_check.sql
```

The `outputs/` folder has saved example results from those checks.

## Note

All names, logs, and data in this repo are fake.
