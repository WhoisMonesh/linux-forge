# [Staging Promotion Blocker] Systemd .socket Unit: dns (socket)

Release automation paused promotion for **Systemd .socket Unit: dns (socket)** (`RH029`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/sock-dns.socket`
- **Validation check:** Expects **`ListenStream=9428`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/sock-dns.socket` in place.
- Re-verify the updated file contents and ensure no stale value remains.
