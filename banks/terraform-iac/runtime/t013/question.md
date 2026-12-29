# [Staging Promotion Blocker] Terraform Resource: aws_db_instance.postgres

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **Terraform Resource: aws_db_instance.postgres** (`T013`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/resources/aws_db_instance_postgres.tf`
- **Validation check:** Expects **`resource "aws_db_instance" "postgres"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/resources/aws_db_instance_postgres.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
