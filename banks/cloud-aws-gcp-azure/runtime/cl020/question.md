# [Post-Deploy Regression] AWS IAM Least-Privilege Policy for crown

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **AWS IAM Least-Privilege Policy for crown** (`CL020`).

- **Host / File:** `/opt/cloud/aws/iam/crown.json`
- **Expected baseline:** **`arn:aws:s3:::crown-bucket/*`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/iam/crown.json` without replacing the entire file with a stub.
- Restore **`arn:aws:s3:::crown-bucket/*`** and confirm the configuration parses cleanly.
