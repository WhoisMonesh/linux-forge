# [Staging Promotion Blocker] Squid ACL Policy: auto (squid)

Release automation paused promotion for **Squid ACL Policy: auto (squid)** (`ED132`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/squid/conf.d/auto.conf`
- **Validation check:** Expects **`allow_auto`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/squid/conf.d/auto.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
