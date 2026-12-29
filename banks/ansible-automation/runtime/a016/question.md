# [Staging Promotion Blocker] Build Ansible Inventory for AP-EAST

Release automation paused promotion for **Build Ansible Inventory for AP-EAST** (`A016`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/ansible/inventories/ap-east/hosts.ini`
- **Validation check:** Expects **`[ap-east_web]`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/ansible/inventories/ap-east/hosts.ini` in place.
- Re-verify the updated file contents and ensure no stale value remains.
