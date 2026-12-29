# [Staging Promotion Blocker] Vault/Vars Config for Role logrotate_app

Release automation paused promotion for **Vault/Vars Config for Role logrotate_app** (`A079`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/ansible/group_vars/logrotate_app.yml`
- **Validation check:** Expects **`role_name: logrotate_app`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/ansible/group_vars/logrotate_app.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
