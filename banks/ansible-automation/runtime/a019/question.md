# [Post-Deploy Regression] Build Ansible Inventory for EDGE-MUM

Following the latest release window, canary verification caught a regression on **Build Ansible Inventory for EDGE-MUM** (`A019`).

- **Host / File:** `/opt/ansible/inventories/edge-mum/hosts.ini`
- **Expected baseline:** **`[edge-mum_web]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/inventories/edge-mum/hosts.ini` without replacing the entire file with a stub.
- Restore **`[edge-mum_web]`** and confirm the configuration parses cleanly.
