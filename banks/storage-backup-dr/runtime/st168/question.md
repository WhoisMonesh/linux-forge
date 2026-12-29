# [Staging Promotion Blocker] NFS Export Definition: gql (nfs)

Release automation paused promotion for **NFS Export Definition: gql (nfs)** (`ST168`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/exports.d/gql.exports`
- **Validation check:** Expects **`/srv/nfs/gql`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/exports.d/gql.exports` in place.
- Re-verify the updated file contents and ensure no stale value remains.
