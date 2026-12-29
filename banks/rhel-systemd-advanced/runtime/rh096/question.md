# [Staging Promotion Blocker] Systemd .path Unit: exp (path)

Release automation paused promotion for **Systemd .path Unit: exp (path)** (`RH096`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/watch-exp.path`
- **Validation check:** Expects **`PathChanged=/opt/watch/exp`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/watch-exp.path` in place.
- Re-verify the updated file contents and ensure no stale value remains.
