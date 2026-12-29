# [Post-Deploy Regression] Build Ansible Inventory for EU-CENTRAL

Following the latest release window, canary verification caught a regression on **Build Ansible Inventory for EU-CENTRAL** (`A013`).

- **Host / File:** `/opt/ansible/inventories/eu-central/hosts.ini`
- **Expected baseline:** **`[eu-central_web]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/inventories/eu-central/hosts.ini` without replacing the entire file with a stub.
- Restore **`[eu-central_web]`** and confirm the configuration parses cleanly.
