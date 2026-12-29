# [Staging Promotion Blocker] NFS Export Definition: mail (nfs)

Release automation paused promotion for **NFS Export Definition: mail (nfs)** (`ST183`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/exports.d/mail.exports`
- **Validation check:** Expects **`/srv/nfs/mail`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/exports.d/mail.exports` in place.
- Re-verify the updated file contents and ensure no stale value remains.
