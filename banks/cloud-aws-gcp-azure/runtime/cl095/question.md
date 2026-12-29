# [Post-Deploy Regression] AWS S3 Lifecycle Policy for horizon-logs

Following the latest release window, canary verification caught a regression on **AWS S3 Lifecycle Policy for horizon-logs** (`CL095`).

- **Host / File:** `/opt/cloud/aws/s3/horizon-lifecycle.json`
- **Expected baseline:** **`expire-horizon`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/s3/horizon-lifecycle.json` without replacing the entire file with a stub.
- Restore **`expire-horizon`** and confirm the configuration parses cleanly.
