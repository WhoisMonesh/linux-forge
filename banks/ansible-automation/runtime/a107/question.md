# [Post-Deploy Regression] Idempotent Ansible Handler: restart elasticsearch

Following the latest release window, canary verification caught a regression on **Idempotent Ansible Handler: restart elasticsearch** (`A107`).

- **Host / File:** `/opt/ansible/handlers/restart_elasticsearch.yml`
- **Expected baseline:** **`restart elasticsearch`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/ansible/handlers/restart_elasticsearch.yml` without replacing the entire file with a stub.
- Restore **`restart elasticsearch`** and confirm the configuration parses cleanly.
