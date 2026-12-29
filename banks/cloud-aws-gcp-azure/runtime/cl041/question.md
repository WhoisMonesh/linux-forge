# [Change Request] AWS IAM Least-Privilege Policy for lantern

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-5683** requires bringing **`AWS IAM Least-Privilege Policy for lantern`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/iam/lantern.json`
- **Required state:** Must enforce **`arn:aws:s3:::lantern-bucket/*`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/iam/lantern.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
