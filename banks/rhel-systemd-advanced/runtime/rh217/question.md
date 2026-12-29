# [Staging Promotion Blocker] tmpfiles.d Cleanup Spec: edge (tmpfiles)

Release automation paused promotion for **tmpfiles.d Cleanup Spec: edge (tmpfiles)** (`RH217`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/tmpfiles.d/edge.conf`
- **Validation check:** Expects **`/run/edge`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/tmpfiles.d/edge.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
