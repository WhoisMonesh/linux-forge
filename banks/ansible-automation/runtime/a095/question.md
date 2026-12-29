# [Post-Deploy Regression] Idempotent Ansible Handler: restart fail2ban

Following the latest release window, canary verification caught a regression on **Idempotent Ansible Handler: restart fail2ban** (`A095`).

- **Host / File:** `/opt/ansible/handlers/restart_fail2ban.yml`
- **Expected baseline:** **`restart fail2ban`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/handlers/restart_fail2ban.yml` without replacing the entire file with a stub.
- Restore **`restart fail2ban`** and confirm the configuration parses cleanly.
