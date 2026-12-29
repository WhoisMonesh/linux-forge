# [Post-Deploy Regression] AWS S3 Lifecycle Policy for nova-logs

Following the latest release window, canary verification caught a regression on **AWS S3 Lifecycle Policy for nova-logs** (`CL114`).

- **Host / File:** `/opt/cloud/aws/s3/nova-lifecycle.json`
- **Expected baseline:** **`expire-nova`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/s3/nova-lifecycle.json` without replacing the entire file with a stub.
- Restore **`expire-nova`** and confirm the configuration parses cleanly.
