# [Staging Promotion Blocker] Systemd .path Unit: etl (path)

Release automation paused promotion for **Systemd .path Unit: etl (path)** (`RH094`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/watch-etl.path`
- **Validation check:** Expects **`PathChanged=/opt/watch/etl`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/watch-etl.path` in place.
- Re-verify the updated file contents and ensure no stale value remains.
