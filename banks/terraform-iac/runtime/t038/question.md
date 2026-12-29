# [Post-Deploy Regression] Terraform Variable: min_nodes (number)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **Terraform Variable: min_nodes (number)** (`T038`).

- **Host / File:** `/opt/terraform/vars/min_nodes.tf`
- **Expected baseline:** **`variable "min_nodes"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/terraform/vars/min_nodes.tf` without replacing the entire file with a stub.
- Restore **`variable "min_nodes"`** and confirm the configuration parses cleanly.
