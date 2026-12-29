# [Post-Deploy Regression] AWS S3 Lifecycle Policy for helix-logs

Following the latest release window, canary verification caught a regression on **AWS S3 Lifecycle Policy for helix-logs** (`CL094`).

- **Host / File:** `/opt/cloud/aws/s3/helix-lifecycle.json`
- **Expected baseline:** **`expire-helix`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/s3/helix-lifecycle.json` without replacing the entire file with a stub.
- Restore **`expire-helix`** and confirm the configuration parses cleanly.
