# [Post-Deploy Regression] AWS S3 Lifecycle Policy for theta-logs

Following the latest release window, canary verification caught a regression on **AWS S3 Lifecycle Policy for theta-logs** (`CL067`).

- **Host / File:** `/opt/cloud/aws/s3/theta-lifecycle.json`
- **Expected baseline:** **`expire-theta`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/s3/theta-lifecycle.json` without replacing the entire file with a stub.
- Restore **`expire-theta`** and confirm the configuration parses cleanly.
