# [Staging Promotion Blocker] NFS Export Definition: inv (nfs)

Release automation paused promotion for **NFS Export Definition: inv (nfs)** (`ST178`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/exports.d/inv.exports`
- **Validation check:** Expects **`/srv/nfs/inv`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/exports.d/inv.exports` in place.
- Re-verify the updated file contents and ensure no stale value remains.
