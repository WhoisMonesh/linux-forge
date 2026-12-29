# [Staging Promotion Blocker] Terraform Resource: aws_s3_bucket.logs

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **Terraform Resource: aws_s3_bucket.logs** (`T012`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/resources/aws_s3_bucket_logs.tf`
- **Validation check:** Expects **`resource "aws_s3_bucket" "logs"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/resources/aws_s3_bucket_logs.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
