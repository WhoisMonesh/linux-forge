# [Post-Deploy Regression] AWS S3 Lifecycle Policy for granite-logs

Following the latest release window, canary verification caught a regression on **AWS S3 Lifecycle Policy for granite-logs** (`CL092`).

- **Host / File:** `/opt/cloud/aws/s3/granite-lifecycle.json`
- **Expected baseline:** **`expire-granite`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/s3/granite-lifecycle.json` without replacing the entire file with a stub.
- Restore **`expire-granite`** and confirm the configuration parses cleanly.
