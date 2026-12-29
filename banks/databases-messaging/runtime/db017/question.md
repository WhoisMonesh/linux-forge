# [Staging Promotion Blocker] PostgreSQL Tuning: config (postgres)

Release automation paused promotion for **PostgreSQL Tuning: config (postgres)** (`DB017`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/postgresql/16/main/conf.d/config.conf`
- **Validation check:** Expects **`max_connections = 200`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/postgresql/16/main/conf.d/config.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
