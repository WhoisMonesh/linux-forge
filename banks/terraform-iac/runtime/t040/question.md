# [Staging Promotion Blocker] Terraform Variable: enable_nat (bool)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **Terraform Variable: enable_nat (bool)** (`T040`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/vars/enable_nat.tf`
- **Validation check:** Expects **`variable "enable_nat"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/vars/enable_nat.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
