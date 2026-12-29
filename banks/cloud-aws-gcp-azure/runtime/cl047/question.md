# [Change Request] AWS IAM Least-Privilege Policy for meadow

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-7603** requires bringing **`AWS IAM Least-Privilege Policy for meadow`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/iam/meadow.json`
- **Required state:** Must enforce **`arn:aws:s3:::meadow-bucket/*`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/iam/meadow.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
