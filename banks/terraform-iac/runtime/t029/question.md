# [Staging Promotion Blocker] Terraform Resource: aws_dynamodb_table.locks

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **Terraform Resource: aws_dynamodb_table.locks** (`T029`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/resources/aws_dynamodb_table_locks.tf`
- **Validation check:** Expects **`resource "aws_dynamodb_table" "locks"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/resources/aws_dynamodb_table_locks.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
