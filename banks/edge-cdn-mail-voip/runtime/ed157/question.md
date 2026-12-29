# [Staging Promotion Blocker] Squid ACL Policy: evt (squid)

Release automation paused promotion for **Squid ACL Policy: evt (squid)** (`ED157`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/squid/conf.d/evt.conf`
- **Validation check:** Expects **`allow_evt`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/squid/conf.d/evt.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
