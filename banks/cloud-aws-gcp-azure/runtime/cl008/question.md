# [Compliance Audit Finding] AWS IAM Least-Privilege Policy for omega

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Internal security & reliability review raised finding **AUD-3669** for **AWS IAM Least-Privilege Policy for omega**.

- **Evidence path:** `/opt/cloud/aws/iam/omega.json`
- **Control requirement:** Configuration must explicitly enforce **`arn:aws:s3:::omega-bucket/*`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/aws/iam/omega.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
