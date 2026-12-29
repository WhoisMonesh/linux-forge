# [Post-Deploy Regression] Terraform Variable: enable_https (bool)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **Terraform Variable: enable_https (bool)** (`T041`).

- **Host / File:** `/opt/terraform/vars/enable_https.tf`
- **Expected baseline:** **`variable "enable_https"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/terraform/vars/enable_https.tf` without replacing the entire file with a stub.
- Restore **`variable "enable_https"`** and confirm the configuration parses cleanly.
