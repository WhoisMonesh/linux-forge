# [Post-Deploy Regression] Build Ansible Inventory for EDGE-NYC

Following the latest release window, canary verification caught a regression on **Build Ansible Inventory for EDGE-NYC** (`A018`).

- **Host / File:** `/opt/ansible/inventories/edge-nyc/hosts.ini`
- **Expected baseline:** **`[edge-nyc_web]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/inventories/edge-nyc/hosts.ini` without replacing the entire file with a stub.
- Restore **`[edge-nyc_web]`** and confirm the configuration parses cleanly.
