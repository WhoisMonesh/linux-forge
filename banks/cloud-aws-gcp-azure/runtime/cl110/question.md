# [Post-Deploy Regression] AWS S3 Lifecycle Policy for meteor-logs

Following the latest release window, canary verification caught a regression on **AWS S3 Lifecycle Policy for meteor-logs** (`CL110`).

- **Host / File:** `/opt/cloud/aws/s3/meteor-lifecycle.json`
- **Expected baseline:** **`expire-meteor`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/s3/meteor-lifecycle.json` without replacing the entire file with a stub.
- Restore **`expire-meteor`** and confirm the configuration parses cleanly.
