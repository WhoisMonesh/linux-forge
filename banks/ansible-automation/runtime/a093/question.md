# [Post-Deploy Regression] Idempotent Ansible Handler: restart redis

Following the latest release window, canary verification caught a regression on **Idempotent Ansible Handler: restart redis** (`A093`).

- **Host / File:** `/opt/ansible/handlers/restart_redis.yml`
- **Expected baseline:** **`restart redis`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/handlers/restart_redis.yml` without replacing the entire file with a stub.
- Restore **`restart redis`** and confirm the configuration parses cleanly.
