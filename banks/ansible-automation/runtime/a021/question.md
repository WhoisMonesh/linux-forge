# [Post-Deploy Regression] Build Ansible Inventory for EDGE-SIN

Following the latest release window, canary verification caught a regression on **Build Ansible Inventory for EDGE-SIN** (`A021`).

- **Host / File:** `/opt/ansible/inventories/edge-sin/hosts.ini`
- **Expected baseline:** **`[edge-sin_web]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/inventories/edge-sin/hosts.ini` without replacing the entire file with a stub.
- Restore **`[edge-sin_web]`** and confirm the configuration parses cleanly.
