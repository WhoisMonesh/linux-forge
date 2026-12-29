# [Staging Promotion Blocker] Build Ansible Inventory for EDGE-TOK

Release automation paused promotion for **Build Ansible Inventory for EDGE-TOK** (`A022`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/ansible/inventories/edge-tok/hosts.ini`
- **Validation check:** Expects **`[edge-tok_web]`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/ansible/inventories/edge-tok/hosts.ini` in place.
- Re-verify the updated file contents and ensure no stale value remains.
