# [Post-Deploy Regression] Ansible: Zero-Downtime Webapp Deploy Playbook

Following the latest release window, canary verification caught a regression on **Ansible: Zero-Downtime Webapp Deploy Playbook** (`A054`).

- **Host / File:** `/opt/ansible/playbooks/deploy-webapp.yml`
- **Expected baseline:** **`git`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/playbooks/deploy-webapp.yml` without replacing the entire file with a stub.
- Restore **`git`** and confirm the configuration parses cleanly.
