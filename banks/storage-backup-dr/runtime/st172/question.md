# [Staging Promotion Blocker] NFS Export Definition: hook (nfs)

Release automation paused promotion for **NFS Export Definition: hook (nfs)** (`ST172`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/exports.d/hook.exports`
- **Validation check:** Expects **`/srv/nfs/hook`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/exports.d/hook.exports` in place.
- Re-verify the updated file contents and ensure no stale value remains.
