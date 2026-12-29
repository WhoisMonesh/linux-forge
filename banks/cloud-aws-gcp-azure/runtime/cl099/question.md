# [Post-Deploy Regression] AWS S3 Lifecycle Policy for kernel-logs

Following the latest release window, canary verification caught a regression on **AWS S3 Lifecycle Policy for kernel-logs** (`CL099`).

- **Host / File:** `/opt/cloud/aws/s3/kernel-lifecycle.json`
- **Expected baseline:** **`expire-kernel`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/s3/kernel-lifecycle.json` without replacing the entire file with a stub.
- Restore **`expire-kernel`** and confirm the configuration parses cleanly.
