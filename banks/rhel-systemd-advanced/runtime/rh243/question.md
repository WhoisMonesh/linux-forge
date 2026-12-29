# [Staging Promotion Blocker] tmpfiles.d Cleanup Spec: kiosk (tmpfiles)

Release automation paused promotion for **tmpfiles.d Cleanup Spec: kiosk (tmpfiles)** (`RH243`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/tmpfiles.d/kiosk.conf`
- **Validation check:** Expects **`/run/kiosk`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/tmpfiles.d/kiosk.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
