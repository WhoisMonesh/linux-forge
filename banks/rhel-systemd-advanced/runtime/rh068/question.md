# [Staging Promotion Blocker] Systemd .path Unit: arch (path)

Release automation paused promotion for **Systemd .path Unit: arch (path)** (`RH068`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/watch-arch.path`
- **Validation check:** Expects **`PathChanged=/opt/watch/arch`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/watch-arch.path` in place.
- Re-verify the updated file contents and ensure no stale value remains.
