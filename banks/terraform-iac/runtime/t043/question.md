# [Post-Deploy Regression] Terraform Variable: db_allocated_gb (number)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **Terraform Variable: db_allocated_gb (number)** (`T043`).

- **Host / File:** `/opt/terraform/vars/db_allocated_gb.tf`
- **Expected baseline:** **`variable "db_allocated_gb"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/terraform/vars/db_allocated_gb.tf` without replacing the entire file with a stub.
- Restore **`variable "db_allocated_gb"`** and confirm the configuration parses cleanly.
