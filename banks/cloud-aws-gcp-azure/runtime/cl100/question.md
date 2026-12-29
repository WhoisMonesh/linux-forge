# [Post-Deploy Regression] AWS S3 Lifecycle Policy for kite-logs

Following the latest release window, canary verification caught a regression on **AWS S3 Lifecycle Policy for kite-logs** (`CL100`).

- **Host / File:** `/opt/cloud/aws/s3/kite-lifecycle.json`
- **Expected baseline:** **`expire-kite`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/s3/kite-lifecycle.json` without replacing the entire file with a stub.
- Restore **`expire-kite`** and confirm the configuration parses cleanly.
