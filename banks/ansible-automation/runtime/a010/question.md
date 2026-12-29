# [Post-Deploy Regression] Build Ansible Inventory for CANARY

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Following the latest release window, canary verification caught a regression on **Build Ansible Inventory for CANARY** (`A010`).

- **Host / File:** `/opt/ansible/inventories/canary/hosts.ini`
- **Expected baseline:** **`[canary_web]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/inventories/canary/hosts.ini` without replacing the entire file with a stub.
- Restore **`[canary_web]`** and confirm the configuration parses cleanly.
