# [Compliance Audit Finding] AWS IAM Least-Privilege Policy for peak

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-9364** for **AWS IAM Least-Privilege Policy for peak**.

- **Evidence path:** `/opt/cloud/aws/iam/peak.json`
- **Control requirement:** Configuration must explicitly enforce **`arn:aws:s3:::peak-bucket/*`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/aws/iam/peak.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
