# [Staging Promotion Blocker] Systemd .socket Unit: app (socket)

Release automation paused promotion for **Systemd .socket Unit: app (socket)** (`RH005`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/sock-app.socket`
- **Validation check:** Expects **`ListenStream=9404`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/sock-app.socket` in place.
- Re-verify the updated file contents and ensure no stale value remains.
