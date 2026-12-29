# [Post-Deploy Regression] AWS S3 Lifecycle Policy for legacy-logs

Following the latest release window, canary verification caught a regression on **AWS S3 Lifecycle Policy for legacy-logs** (`CL103`).

- **Host / File:** `/opt/cloud/aws/s3/legacy-lifecycle.json`
- **Expected baseline:** **`expire-legacy`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/s3/legacy-lifecycle.json` without replacing the entire file with a stub.
- Restore **`expire-legacy`** and confirm the configuration parses cleanly.
