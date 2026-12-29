# [Staging Promotion Blocker] Squid ACL Policy: dns (squid)

Release automation paused promotion for **Squid ACL Policy: dns (squid)** (`ED153`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/squid/conf.d/dns.conf`
- **Validation check:** Expects **`allow_dns`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/squid/conf.d/dns.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
