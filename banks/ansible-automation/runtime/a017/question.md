# [Staging Promotion Blocker] Build Ansible Inventory for EDGE-LON

Release automation paused promotion for **Build Ansible Inventory for EDGE-LON** (`A017`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/ansible/inventories/edge-lon/hosts.ini`
- **Validation check:** Expects **`[edge-lon_web]`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/ansible/inventories/edge-lon/hosts.ini` in place.
- Re-verify the updated file contents and ensure no stale value remains.
