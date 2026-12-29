# [Staging Promotion Blocker] Squid ACL Policy: cms (squid)

Release automation paused promotion for **Squid ACL Policy: cms (squid)** (`ED147`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/squid/conf.d/cms.conf`
- **Validation check:** Expects **`allow_cms`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/squid/conf.d/cms.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
