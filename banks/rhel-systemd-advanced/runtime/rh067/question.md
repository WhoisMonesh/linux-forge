# [Staging Promotion Blocker] Systemd .path Unit: app (path)

Release automation paused promotion for **Systemd .path Unit: app (path)** (`RH067`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/watch-app.path`
- **Validation check:** Expects **`PathChanged=/opt/watch/app`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/watch-app.path` in place.
- Re-verify the updated file contents and ensure no stale value remains.
