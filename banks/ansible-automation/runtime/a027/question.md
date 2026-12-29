# [Post-Deploy Regression] Build Ansible Inventory for EDGE-LAX

Following the latest release window, canary verification caught a regression on **Build Ansible Inventory for EDGE-LAX** (`A027`).

- **Host / File:** `/opt/ansible/inventories/edge-lax/hosts.ini`
- **Expected baseline:** **`[edge-lax_web]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/inventories/edge-lax/hosts.ini` without replacing the entire file with a stub.
- Restore **`[edge-lax_web]`** and confirm the configuration parses cleanly.
