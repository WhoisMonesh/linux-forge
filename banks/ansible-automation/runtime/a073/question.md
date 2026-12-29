# [Staging Promotion Blocker] Vault/Vars Config for Role sysctl_tuning

Release automation paused promotion for **Vault/Vars Config for Role sysctl_tuning** (`A073`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/ansible/group_vars/sysctl_tuning.yml`
- **Validation check:** Expects **`role_name: sysctl_tuning`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/ansible/group_vars/sysctl_tuning.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
