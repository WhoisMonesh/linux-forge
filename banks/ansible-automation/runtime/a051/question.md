# [Staging Promotion Blocker] Ansible: Sync /etc/hosts Entries Playbook

Release automation paused promotion for **Ansible: Sync /etc/hosts Entries Playbook** (`A051`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/ansible/playbooks/configure-hosts.yml`
- **Validation check:** Expects **`/etc/hosts`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/ansible/playbooks/configure-hosts.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
