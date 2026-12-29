# [Change Request] AWS IAM Least-Privilege Policy for fiber

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-1893** requires bringing **`AWS IAM Least-Privilege Policy for fiber`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/iam/fiber.json`
- **Required state:** Must enforce **`arn:aws:s3:::fiber-bucket/*`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/iam/fiber.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
