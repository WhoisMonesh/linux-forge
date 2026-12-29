# [Post-Deploy Regression] AWS IAM Least-Privilege Policy for nimbus

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **AWS IAM Least-Privilege Policy for nimbus** (`CL052`).

- **Host / File:** `/opt/cloud/aws/iam/nimbus.json`
- **Expected baseline:** **`arn:aws:s3:::nimbus-bucket/*`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/iam/nimbus.json` without replacing the entire file with a stub.
- Restore **`arn:aws:s3:::nimbus-bucket/*`** and confirm the configuration parses cleanly.
