# [Staging Promotion Blocker] Squid ACL Policy: bak (squid)

Release automation paused promotion for **Squid ACL Policy: bak (squid)** (`ED133`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/squid/conf.d/bak.conf`
- **Validation check:** Expects **`allow_bak`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/squid/conf.d/bak.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
