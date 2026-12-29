# [Post-Deploy Regression] Idempotent Ansible Handler: restart postgresql

Following the latest release window, canary verification caught a regression on **Idempotent Ansible Handler: restart postgresql** (`A092`).

- **Host / File:** `/opt/ansible/handlers/restart_postgresql.yml`
- **Expected baseline:** **`restart postgresql`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/handlers/restart_postgresql.yml` without replacing the entire file with a stub.
- Restore **`restart postgresql`** and confirm the configuration parses cleanly.
