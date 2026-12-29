# [Compliance Audit Finding] AWS IAM Least-Privilege Policy for legacy

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-9362** for **AWS IAM Least-Privilege Policy for legacy**.

- **Evidence path:** `/opt/cloud/aws/iam/legacy.json`
- **Control requirement:** Configuration must explicitly enforce **`arn:aws:s3:::legacy-bucket/*`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/aws/iam/legacy.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
