# [Post-Deploy Regression] AWS S3 Lifecycle Policy for nexus-logs

Following the latest release window, canary verification caught a regression on **AWS S3 Lifecycle Policy for nexus-logs** (`CL111`).

- **Host / File:** `/opt/cloud/aws/s3/nexus-lifecycle.json`
- **Expected baseline:** **`expire-nexus`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/s3/nexus-lifecycle.json` without replacing the entire file with a stub.
- Restore **`expire-nexus`** and confirm the configuration parses cleanly.
