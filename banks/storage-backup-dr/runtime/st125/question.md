# [Staging Promotion Blocker] NFS Export Definition: acct (nfs)

Release automation paused promotion for **NFS Export Definition: acct (nfs)** (`ST125`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/exports.d/acct.exports`
- **Validation check:** Expects **`/srv/nfs/acct`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/exports.d/acct.exports` in place.
- Re-verify the updated file contents and ensure no stale value remains.
