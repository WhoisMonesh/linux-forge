# [Staging Promotion Blocker] Idempotent Ansible Handler: restart kafka

Release automation paused promotion for **Idempotent Ansible Handler: restart kafka** (`A106`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/ansible/handlers/restart_kafka.yml`
- **Validation check:** Expects **`restart kafka`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/ansible/handlers/restart_kafka.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
