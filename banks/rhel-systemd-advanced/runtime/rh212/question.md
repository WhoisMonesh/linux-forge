# [Staging Promotion Blocker] tmpfiles.d Cleanup Spec: cron (tmpfiles)

Release automation paused promotion for **tmpfiles.d Cleanup Spec: cron (tmpfiles)** (`RH212`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/tmpfiles.d/cron.conf`
- **Validation check:** Expects **`/run/cron`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/tmpfiles.d/cron.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
