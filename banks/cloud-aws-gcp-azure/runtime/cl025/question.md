# [Change Request] AWS IAM Least-Privilege Policy for falcon

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-5007** requires bringing **`AWS IAM Least-Privilege Policy for falcon`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/iam/falcon.json`
- **Required state:** Must enforce **`arn:aws:s3:::falcon-bucket/*`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/iam/falcon.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
