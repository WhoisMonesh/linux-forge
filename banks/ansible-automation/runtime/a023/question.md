# [Post-Deploy Regression] Build Ansible Inventory for EDGE-SYD

Following the latest release window, canary verification caught a regression on **Build Ansible Inventory for EDGE-SYD** (`A023`).

- **Host / File:** `/opt/ansible/inventories/edge-syd/hosts.ini`
- **Expected baseline:** **`[edge-syd_web]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/inventories/edge-syd/hosts.ini` without replacing the entire file with a stub.
- Restore **`[edge-syd_web]`** and confirm the configuration parses cleanly.
