# [Change Request] AWS IAM Least-Privilege Policy for lens

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-4340** requires bringing **`AWS IAM Least-Privilege Policy for lens`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/iam/lens.json`
- **Required state:** Must enforce **`arn:aws:s3:::lens-bucket/*`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/iam/lens.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
