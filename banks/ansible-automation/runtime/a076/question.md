# [Staging Promotion Blocker] Vault/Vars Config for Role cron_jobs

Release automation paused promotion for **Vault/Vars Config for Role cron_jobs** (`A076`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/ansible/group_vars/cron_jobs.yml`
- **Validation check:** Expects **`role_name: cron_jobs`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/ansible/group_vars/cron_jobs.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
