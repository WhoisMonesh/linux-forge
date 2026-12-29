# [Staging Promotion Blocker] Terraform Variable: instance_type (string)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **Terraform Variable: instance_type (string)** (`T037`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/vars/instance_type.tf`
- **Validation check:** Expects **`variable "instance_type"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/vars/instance_type.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
