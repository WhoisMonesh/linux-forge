# [Post-Deploy Regression] AWS S3 Lifecycle Policy for harbor-logs

Following the latest release window, canary verification caught a regression on **AWS S3 Lifecycle Policy for harbor-logs** (`CL093`).

- **Host / File:** `/opt/cloud/aws/s3/harbor-lifecycle.json`
- **Expected baseline:** **`expire-harbor`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/s3/harbor-lifecycle.json` without replacing the entire file with a stub.
- Restore **`expire-harbor`** and confirm the configuration parses cleanly.
