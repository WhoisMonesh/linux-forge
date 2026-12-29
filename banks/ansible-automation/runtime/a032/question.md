# [Post-Deploy Regression] Ansible: Deploy Node Exporter Playbook

Following the latest release window, canary verification caught a regression on **Ansible: Deploy Node Exporter Playbook** (`A032`).

- **Host / File:** `/opt/ansible/playbooks/install-node-exp.yml`
- **Expected baseline:** **`node_exporter`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/playbooks/install-node-exp.yml` without replacing the entire file with a stub.
- Restore **`node_exporter`** and confirm the configuration parses cleanly.
