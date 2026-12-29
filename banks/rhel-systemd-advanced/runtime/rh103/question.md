# [Staging Promotion Blocker] Systemd .path Unit: fw (path)

Release automation paused promotion for **Systemd .path Unit: fw (path)** (`RH103`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/watch-fw.path`
- **Validation check:** Expects **`PathChanged=/opt/watch/fw`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/watch-fw.path` in place.
- Re-verify the updated file contents and ensure no stale value remains.
