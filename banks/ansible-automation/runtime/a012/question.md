# [Post-Deploy Regression] Build Ansible Inventory for US-WEST

Following the latest release window, canary verification caught a regression on **Build Ansible Inventory for US-WEST** (`A012`).

- **Host / File:** `/opt/ansible/inventories/us-west/hosts.ini`
- **Expected baseline:** **`[us-west_web]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/inventories/us-west/hosts.ini` without replacing the entire file with a stub.
- Restore **`[us-west_web]`** and confirm the configuration parses cleanly.
