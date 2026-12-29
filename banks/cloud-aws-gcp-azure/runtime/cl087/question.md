# [Post-Deploy Regression] AWS S3 Lifecycle Policy for flare-logs

Following the latest release window, canary verification caught a regression on **AWS S3 Lifecycle Policy for flare-logs** (`CL087`).

- **Host / File:** `/opt/cloud/aws/s3/flare-lifecycle.json`
- **Expected baseline:** **`expire-flare`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/s3/flare-lifecycle.json` without replacing the entire file with a stub.
- Restore **`expire-flare`** and confirm the configuration parses cleanly.
