# [Change Request] Terraform Resource: aws_s3_bucket.assets

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Production change ticket **CR-6203** requires bringing **`Terraform Resource: aws_s3_bucket.assets`** back into baseline compliance.

- **Target config:** `/opt/terraform/resources/aws_s3_bucket_assets.tf`
- **Required state:** Must enforce **`resource "aws_s3_bucket" "assets"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/terraform/resources/aws_s3_bucket_assets.tf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
