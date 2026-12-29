# [Staging Promotion Blocker] Squid ACL Policy: flag (squid)

Release automation paused promotion for **Squid ACL Policy: flag (squid)** (`ED162`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/squid/conf.d/flag.conf`
- **Validation check:** Expects **`allow_flag`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/squid/conf.d/flag.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
