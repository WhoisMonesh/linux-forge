# [Staging Promotion Blocker] Systemd .path Unit: ing (path)

Release automation paused promotion for **Systemd .path Unit: ing (path)** (`RH115`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/watch-ing.path`
- **Validation check:** Expects **`PathChanged=/opt/watch/ing`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/watch-ing.path` in place.
- Re-verify the updated file contents and ensure no stale value remains.
