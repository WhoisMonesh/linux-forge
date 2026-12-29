# [Staging Promotion Blocker] Squid ACL Policy: fin (squid)

Release automation paused promotion for **Squid ACL Policy: fin (squid)** (`ED161`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/squid/conf.d/fin.conf`
- **Validation check:** Expects **`allow_fin`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/squid/conf.d/fin.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
