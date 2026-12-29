# [Staging Promotion Blocker] Squid ACL Policy: cdn (squid)

Release automation paused promotion for **Squid ACL Policy: cdn (squid)** (`ED142`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/squid/conf.d/cdn.conf`
- **Validation check:** Expects **`allow_cdn`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/squid/conf.d/cdn.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
