# [Staging Promotion Blocker] Squid ACL Policy: bus (squid)

Release automation paused promotion for **Squid ACL Policy: bus (squid)** (`ED138`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/squid/conf.d/bus.conf`
- **Validation check:** Expects **`allow_bus`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/squid/conf.d/bus.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
