# [Staging Promotion Blocker] Systemd .path Unit: cron (path)

Release automation paused promotion for **Systemd .path Unit: cron (path)** (`RH088`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/watch-cron.path`
- **Validation check:** Expects **`PathChanged=/opt/watch/cron`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/watch-cron.path` in place.
- Re-verify the updated file contents and ensure no stale value remains.
