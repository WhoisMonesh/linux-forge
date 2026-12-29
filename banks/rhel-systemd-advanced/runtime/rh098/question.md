# [Staging Promotion Blocker] Systemd .path Unit: file (path)

Release automation paused promotion for **Systemd .path Unit: file (path)** (`RH098`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/watch-file.path`
- **Validation check:** Expects **`PathChanged=/opt/watch/file`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/watch-file.path` in place.
- Re-verify the updated file contents and ensure no stale value remains.
