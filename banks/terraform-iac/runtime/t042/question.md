# [Staging Promotion Blocker] Terraform Variable: db_engine_version (string)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **Terraform Variable: db_engine_version (string)** (`T042`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/vars/db_engine_version.tf`
- **Validation check:** Expects **`variable "db_engine_version"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/vars/db_engine_version.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
