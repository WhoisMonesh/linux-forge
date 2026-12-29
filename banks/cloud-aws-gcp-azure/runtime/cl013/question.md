# [Change Request] AWS IAM Least-Privilege Policy for carbon

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-8010** requires bringing **`AWS IAM Least-Privilege Policy for carbon`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/iam/carbon.json`
- **Required state:** Must enforce **`arn:aws:s3:::carbon-bucket/*`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/iam/carbon.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
