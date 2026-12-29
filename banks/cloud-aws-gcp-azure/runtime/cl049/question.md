# [Change Request] AWS IAM Least-Privilege Policy for mesh

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-7971** requires bringing **`AWS IAM Least-Privilege Policy for mesh`** back into baseline compliance.

- **Target config:** `/opt/cloud/aws/iam/mesh.json`
- **Required state:** Must enforce **`arn:aws:s3:::mesh-bucket/*`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/aws/iam/mesh.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
