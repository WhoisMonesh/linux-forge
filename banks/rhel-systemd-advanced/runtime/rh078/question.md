# [Staging Promotion Blocker] Systemd .path Unit: calc (path)

Release automation paused promotion for **Systemd .path Unit: calc (path)** (`RH078`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/watch-calc.path`
- **Validation check:** Expects **`PathChanged=/opt/watch/calc`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/watch-calc.path` in place.
- Re-verify the updated file contents and ensure no stale value remains.
