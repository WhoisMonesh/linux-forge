# [On-Call Handoff] Terraform Resource: aws_s3_bucket.backups

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Previous on-call escalated **Terraform Resource: aws_s3_bucket.backups** (`T010`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/terraform/resources/aws_s3_bucket_backups.tf`
- **Goal:** Ensure **`resource "aws_s3_bucket" "backups"`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/terraform/resources/aws_s3_bucket_backups.tf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
