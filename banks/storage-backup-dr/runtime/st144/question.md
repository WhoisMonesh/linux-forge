# [Staging Promotion Blocker] NFS Export Definition: chat (nfs)

Release automation paused promotion for **NFS Export Definition: chat (nfs)** (`ST144`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/exports.d/chat.exports`
- **Validation check:** Expects **`/srv/nfs/chat`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/exports.d/chat.exports` in place.
- Re-verify the updated file contents and ensure no stale value remains.
