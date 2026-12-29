# [Staging Promotion Blocker] Squid ACL Policy: docs (squid)

Release automation paused promotion for **Squid ACL Policy: docs (squid)** (`ED154`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/squid/conf.d/docs.conf`
- **Validation check:** Expects **`allow_docs`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/squid/conf.d/docs.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
