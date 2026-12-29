# [Compliance Audit Finding] AWS IAM Least-Privilege Policy for cipher

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-6904** for **AWS IAM Least-Privilege Policy for cipher**.

- **Evidence path:** `/opt/cloud/aws/iam/cipher.json`
- **Control requirement:** Configuration must explicitly enforce **`arn:aws:s3:::cipher-bucket/*`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/aws/iam/cipher.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
