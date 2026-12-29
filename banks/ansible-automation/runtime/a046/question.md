# [Post-Deploy Regression] Ansible: Configure NTP Time Sync Playbook

Following the latest release window, canary verification caught a regression on **Ansible: Configure NTP Time Sync Playbook** (`A046`).

- **Host / File:** `/opt/ansible/playbooks/configure-ntp.yml`
- **Expected baseline:** **`chrony`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/playbooks/configure-ntp.yml` without replacing the entire file with a stub.
- Restore **`chrony`** and confirm the configuration parses cleanly.
