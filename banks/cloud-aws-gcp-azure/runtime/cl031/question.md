# [Compliance Audit Finding] AWS IAM Least-Privilege Policy for glide

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-1828** for **AWS IAM Least-Privilege Policy for glide**.

- **Evidence path:** `/opt/cloud/aws/iam/glide.json`
- **Control requirement:** Configuration must explicitly enforce **`arn:aws:s3:::glide-bucket/*`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/aws/iam/glide.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
