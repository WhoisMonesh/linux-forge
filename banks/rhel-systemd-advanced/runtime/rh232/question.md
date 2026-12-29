# [Staging Promotion Blocker] tmpfiles.d Cleanup Spec: gw (tmpfiles)

Release automation paused promotion for **tmpfiles.d Cleanup Spec: gw (tmpfiles)** (`RH232`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/tmpfiles.d/gw.conf`
- **Validation check:** Expects **`/run/gw`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/tmpfiles.d/gw.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
