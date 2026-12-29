# [Post-Deploy Regression] AWS IAM Least-Privilege Policy for node

Following the latest release window, canary verification caught a regression on **AWS IAM Least-Privilege Policy for node** (`CL053`).

- **Host / File:** `/opt/cloud/aws/iam/node.json`
- **Expected baseline:** **`arn:aws:s3:::node-bucket/*`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/iam/node.json` without replacing the entire file with a stub.
- Restore **`arn:aws:s3:::node-bucket/*`** and confirm the configuration parses cleanly.
