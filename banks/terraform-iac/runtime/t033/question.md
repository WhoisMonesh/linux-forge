# [Staging Promotion Blocker] Terraform Resource: azurerm_resource_group.core

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **Terraform Resource: azurerm_resource_group.core** (`T033`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/resources/azurerm_resource_group_core.tf`
- **Validation check:** Expects **`resource "azurerm_resource_group" "core"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/resources/azurerm_resource_group_core.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
