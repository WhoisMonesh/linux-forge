# [Compliance Audit Finding] AWS IAM Least-Privilege Policy for jet

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-2508** for **AWS IAM Least-Privilege Policy for jet**.

- **Evidence path:** `/opt/cloud/aws/iam/jet.json`
- **Control requirement:** Configuration must explicitly enforce **`arn:aws:s3:::jet-bucket/*`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/aws/iam/jet.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
