# [Staging Promotion Blocker] Squid ACL Policy: batch (squid)

Release automation paused promotion for **Squid ACL Policy: batch (squid)** (`ED134`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/squid/conf.d/batch.conf`
- **Validation check:** Expects **`allow_batch`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/squid/conf.d/batch.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
