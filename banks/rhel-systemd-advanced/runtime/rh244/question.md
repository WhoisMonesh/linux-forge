# [Staging Promotion Blocker] tmpfiles.d Cleanup Spec: log (tmpfiles)

Release automation paused promotion for **tmpfiles.d Cleanup Spec: log (tmpfiles)** (`RH244`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/tmpfiles.d/log.conf`
- **Validation check:** Expects **`/run/log`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/tmpfiles.d/log.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
