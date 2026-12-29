# [Post-Deploy Regression] AWS S3 Lifecycle Policy for matrix-logs

Following the latest release window, canary verification caught a regression on **AWS S3 Lifecycle Policy for matrix-logs** (`CL106`).

- **Host / File:** `/opt/cloud/aws/s3/matrix-lifecycle.json`
- **Expected baseline:** **`expire-matrix`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/s3/matrix-lifecycle.json` without replacing the entire file with a stub.
- Restore **`expire-matrix`** and confirm the configuration parses cleanly.
