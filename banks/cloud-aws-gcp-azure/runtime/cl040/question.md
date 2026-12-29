# [Compliance Audit Finding] AWS IAM Least-Privilege Policy for kite

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-1750** for **AWS IAM Least-Privilege Policy for kite**.

- **Evidence path:** `/opt/cloud/aws/iam/kite.json`
- **Control requirement:** Configuration must explicitly enforce **`arn:aws:s3:::kite-bucket/*`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/aws/iam/kite.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
