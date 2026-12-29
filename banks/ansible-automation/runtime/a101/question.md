# [Staging Promotion Blocker] Idempotent Ansible Handler: restart rsyslog

Release automation paused promotion for **Idempotent Ansible Handler: restart rsyslog** (`A101`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/ansible/handlers/restart_rsyslog.yml`
- **Validation check:** Expects **`restart rsyslog`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/ansible/handlers/restart_rsyslog.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
