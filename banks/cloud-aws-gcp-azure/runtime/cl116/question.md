# [Post-Deploy Regression] AWS S3 Lifecycle Policy for onyx-logs

Following the latest release window, canary verification caught a regression on **AWS S3 Lifecycle Policy for onyx-logs** (`CL116`).

- **Host / File:** `/opt/cloud/aws/s3/onyx-lifecycle.json`
- **Expected baseline:** **`expire-onyx`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/s3/onyx-lifecycle.json` without replacing the entire file with a stub.
- Restore **`expire-onyx`** and confirm the configuration parses cleanly.
