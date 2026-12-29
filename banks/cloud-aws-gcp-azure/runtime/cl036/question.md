# [Change Request] AWS IAM Least-Privilege Policy for iron

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-6924** requires bringing **`AWS IAM Least-Privilege Policy for iron`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/iam/iron.json`
- **Required state:** Must enforce **`arn:aws:s3:::iron-bucket/*`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/iam/iron.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
