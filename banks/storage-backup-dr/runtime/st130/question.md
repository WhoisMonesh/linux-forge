# [Staging Promotion Blocker] NFS Export Definition: arch (nfs)

Release automation paused promotion for **NFS Export Definition: arch (nfs)** (`ST130`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/exports.d/arch.exports`
- **Validation check:** Expects **`/srv/nfs/arch`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/exports.d/arch.exports` in place.
- Re-verify the updated file contents and ensure no stale value remains.
