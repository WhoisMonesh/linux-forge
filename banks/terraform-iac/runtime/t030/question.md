# [Staging Promotion Blocker] Terraform Resource: aws_secretsmanager_secret.db

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **Terraform Resource: aws_secretsmanager_secret.db** (`T030`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/resources/aws_secretsmanager_secret_db.tf`
- **Validation check:** Expects **`resource "aws_secretsmanager_secret" "db"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/resources/aws_secretsmanager_secret_db.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
