# [Staging Promotion Blocker] Systemd .socket Unit: gql (socket)

Release automation paused promotion for **Systemd .socket Unit: gql (socket)** (`RH044`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/sock-gql.socket`
- **Validation check:** Expects **`ListenStream=9443`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/sock-gql.socket` in place.
- Re-verify the updated file contents and ensure no stale value remains.
