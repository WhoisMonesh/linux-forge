# [Compliance Audit Finding] AWS IAM Least-Privilege Policy for apex

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Internal security & reliability review raised finding **AUD-6430** for **AWS IAM Least-Privilege Policy for apex**.

- **Evidence path:** `/opt/cloud/aws/iam/apex.json`
- **Control requirement:** Configuration must explicitly enforce **`arn:aws:s3:::apex-bucket/*`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/aws/iam/apex.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
