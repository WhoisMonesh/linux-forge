# [Staging Promotion Blocker] NFS Export Definition: mesh (nfs)

Release automation paused promotion for **NFS Export Definition: mesh (nfs)** (`ST185`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/exports.d/mesh.exports`
- **Validation check:** Expects **`/srv/nfs/mesh`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/exports.d/mesh.exports` in place.
- Re-verify the updated file contents and ensure no stale value remains.
