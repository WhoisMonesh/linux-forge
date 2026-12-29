# [Post-Deploy Regression] Idempotent Ansible Handler: restart kibana

Following the latest release window, canary verification caught a regression on **Idempotent Ansible Handler: restart kibana** (`A108`).

- **Host / File:** `/opt/ansible/handlers/restart_kibana.yml`
- **Expected baseline:** **`restart kibana`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/handlers/restart_kibana.yml` without replacing the entire file with a stub.
- Restore **`restart kibana`** and confirm the configuration parses cleanly.
