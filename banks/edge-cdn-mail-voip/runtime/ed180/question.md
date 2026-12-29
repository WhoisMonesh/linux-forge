# [Staging Promotion Blocker] Squid ACL Policy: key (squid)

Release automation paused promotion for **Squid ACL Policy: key (squid)** (`ED180`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/squid/conf.d/key.conf`
- **Validation check:** Expects **`allow_key`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/squid/conf.d/key.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
