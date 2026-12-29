# [Staging Promotion Blocker] Ansible: Install Rsync Sync Tool Playbook

Release automation paused promotion for **Ansible: Install Rsync Sync Tool Playbook** (`A039`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/ansible/playbooks/install-rsync.yml`
- **Validation check:** Expects **`rsync`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/ansible/playbooks/install-rsync.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
