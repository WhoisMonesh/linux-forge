# [Post-Deploy Regression] Idempotent Ansible Handler: restart grafana

Following the latest release window, canary verification caught a regression on **Idempotent Ansible Handler: restart grafana** (`A097`).

- **Host / File:** `/opt/ansible/handlers/restart_grafana.yml`
- **Expected baseline:** **`restart grafana`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/handlers/restart_grafana.yml` without replacing the entire file with a stub.
- Restore **`restart grafana`** and confirm the configuration parses cleanly.
