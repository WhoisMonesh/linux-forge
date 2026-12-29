# [Post-Deploy Regression] AWS IAM Least-Privilege Policy for gamma

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Following the latest release window, canary verification caught a regression on **AWS IAM Least-Privilege Policy for gamma** (`CL003`).

- **Host / File:** `/opt/cloud/aws/iam/gamma.json`
- **Expected baseline:** **`arn:aws:s3:::gamma-bucket/*`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/iam/gamma.json` without replacing the entire file with a stub.
- Restore **`arn:aws:s3:::gamma-bucket/*`** and confirm the configuration parses cleanly.
