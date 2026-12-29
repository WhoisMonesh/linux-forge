# [Staging Promotion Blocker] NFS Export Definition: crm (nfs)

Release automation paused promotion for **NFS Export Definition: crm (nfs)** (`ST149`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/exports.d/crm.exports`
- **Validation check:** Expects **`/srv/nfs/crm`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/exports.d/crm.exports` in place.
- Re-verify the updated file contents and ensure no stale value remains.
