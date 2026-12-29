# [Post-Deploy Regression] AWS S3 Lifecycle Policy for bridge-logs

Following the latest release window, canary verification caught a regression on **AWS S3 Lifecycle Policy for bridge-logs** (`CL072`).

- **Host / File:** `/opt/cloud/aws/s3/bridge-lifecycle.json`
- **Expected baseline:** **`expire-bridge`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/s3/bridge-lifecycle.json` without replacing the entire file with a stub.
- Restore **`expire-bridge`** and confirm the configuration parses cleanly.
