# [Staging Promotion Blocker] tmpfiles.d Cleanup Spec: key (tmpfiles)

Release automation paused promotion for **tmpfiles.d Cleanup Spec: key (tmpfiles)** (`RH242`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/tmpfiles.d/key.conf`
- **Validation check:** Expects **`/run/key`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/tmpfiles.d/key.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
