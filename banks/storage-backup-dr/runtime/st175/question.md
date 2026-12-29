# [Staging Promotion Blocker] NFS Export Definition: idx (nfs)

Release automation paused promotion for **NFS Export Definition: idx (nfs)** (`ST175`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/exports.d/idx.exports`
- **Validation check:** Expects **`/srv/nfs/idx`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/exports.d/idx.exports` in place.
- Re-verify the updated file contents and ensure no stale value remains.
