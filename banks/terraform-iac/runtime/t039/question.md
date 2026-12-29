# [Staging Promotion Blocker] Terraform Variable: max_nodes (number)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **Terraform Variable: max_nodes (number)** (`T039`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/vars/max_nodes.tf`
- **Validation check:** Expects **`variable "max_nodes"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/vars/max_nodes.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
