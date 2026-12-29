# [Staging Promotion Blocker] Build Ansible Inventory for EDGE-ORD

Release automation paused promotion for **Build Ansible Inventory for EDGE-ORD** (`A026`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/ansible/inventories/edge-ord/hosts.ini`
- **Validation check:** Expects **`[edge-ord_web]`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/ansible/inventories/edge-ord/hosts.ini` in place.
- Re-verify the updated file contents and ensure no stale value remains.
