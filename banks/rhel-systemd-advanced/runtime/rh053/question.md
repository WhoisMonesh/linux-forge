# [Staging Promotion Blocker] Systemd .socket Unit: ing (socket)

Release automation paused promotion for **Systemd .socket Unit: ing (socket)** (`RH053`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/sock-ing.socket`
- **Validation check:** Expects **`ListenStream=9452`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/sock-ing.socket` in place.
- Re-verify the updated file contents and ensure no stale value remains.
