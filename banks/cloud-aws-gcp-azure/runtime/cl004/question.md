# [Change Request] AWS IAM Least-Privilege Policy for delta

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Production change ticket **CR-5272** requires bringing **`AWS IAM Least-Privilege Policy for delta`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/iam/delta.json`
- **Required state:** Must enforce **`arn:aws:s3:::delta-bucket/*`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/iam/delta.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
