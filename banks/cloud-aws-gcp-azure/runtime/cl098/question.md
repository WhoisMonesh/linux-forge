# [Post-Deploy Regression] AWS S3 Lifecycle Policy for jet-logs

Following the latest release window, canary verification caught a regression on **AWS S3 Lifecycle Policy for jet-logs** (`CL098`).

- **Host / File:** `/opt/cloud/aws/s3/jet-lifecycle.json`
- **Expected baseline:** **`expire-jet`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/s3/jet-lifecycle.json` without replacing the entire file with a stub.
- Restore **`expire-jet`** and confirm the configuration parses cleanly.
