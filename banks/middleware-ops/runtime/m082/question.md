# [Staging Promotion Blocker] Nightly Redis Snapshot Cron

Release automation paused promotion for **Nightly Redis Snapshot Cron** (`M082`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/cron.d/redis-bgsave`
- **Validation check:** Expects **`0 2 * * * root /usr/local/bin/redis-bgsave.sh`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/cron.d/redis-bgsave` in place.
- Re-verify the updated file contents and ensure no stale value remains.
