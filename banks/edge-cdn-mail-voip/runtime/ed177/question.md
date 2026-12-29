# [Staging Promotion Blocker] Squid ACL Policy: ing (squid)

Release automation paused promotion for **Squid ACL Policy: ing (squid)** (`ED177`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/squid/conf.d/ing.conf`
- **Validation check:** Expects **`allow_ing`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/squid/conf.d/ing.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
