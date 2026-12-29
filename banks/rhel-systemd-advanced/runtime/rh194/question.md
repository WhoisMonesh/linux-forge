# [Staging Promotion Blocker] tmpfiles.d Cleanup Spec: auto (tmpfiles)

Release automation paused promotion for **tmpfiles.d Cleanup Spec: auto (tmpfiles)** (`RH194`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/tmpfiles.d/auto.conf`
- **Validation check:** Expects **`/run/auto`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/tmpfiles.d/auto.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
