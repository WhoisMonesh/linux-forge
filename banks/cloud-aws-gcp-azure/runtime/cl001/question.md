# [Post-Deploy Regression] AWS IAM Least-Privilege Policy for alpha

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Following the latest release window, canary verification caught a regression on **AWS IAM Least-Privilege Policy for alpha** (`CL001`).

- **Host / File:** `/opt/cloud/aws/iam/alpha.json`
- **Expected baseline:** **`arn:aws:s3:::alpha-bucket/*`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/aws/iam/alpha.json` without replacing the entire file with a stub.
- Restore **`arn:aws:s3:::alpha-bucket/*`** and confirm the configuration parses cleanly.
