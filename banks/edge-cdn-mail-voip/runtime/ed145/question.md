# [Staging Promotion Blocker] Squid ACL Policy: ci (squid)

Release automation paused promotion for **Squid ACL Policy: ci (squid)** (`ED145`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/squid/conf.d/ci.conf`
- **Validation check:** Expects **`allow_ci`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/squid/conf.d/ci.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
