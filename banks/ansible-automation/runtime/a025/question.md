# [Staging Promotion Blocker] Build Ansible Inventory for EDGE-YYZ

Release automation paused promotion for **Build Ansible Inventory for EDGE-YYZ** (`A025`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/ansible/inventories/edge-yyz/hosts.ini`
- **Validation check:** Expects **`[edge-yyz_web]`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/ansible/inventories/edge-yyz/hosts.ini` in place.
- Re-verify the updated file contents and ensure no stale value remains.
