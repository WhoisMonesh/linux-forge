# [Post-Deploy Regression] AWS S3 Lifecycle Policy for beacon-logs

Following the latest release window, canary verification caught a regression on **AWS S3 Lifecycle Policy for beacon-logs** (`CL071`).

- **Host / File:** `/opt/cloud/aws/s3/beacon-lifecycle.json`
- **Expected baseline:** **`expire-beacon`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/s3/beacon-lifecycle.json` without replacing the entire file with a stub.
- Restore **`expire-beacon`** and confirm the configuration parses cleanly.
