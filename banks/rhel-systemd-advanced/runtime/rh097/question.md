# [Staging Promotion Blocker] Systemd .path Unit: fed (path)

Release automation paused promotion for **Systemd .path Unit: fed (path)** (`RH097`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/watch-fed.path`
- **Validation check:** Expects **`PathChanged=/opt/watch/fed`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/watch-fed.path` in place.
- Re-verify the updated file contents and ensure no stale value remains.
