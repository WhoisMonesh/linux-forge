# [Staging Promotion Blocker] MySQL/MariaDB Tuning: graphql (mysql)

Release automation paused promotion for **MySQL/MariaDB Tuning: graphql (mysql)** (`DB086`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/mysql/mysql.conf.d/graphql.cnf`
- **Validation check:** Expects **`# graphql`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/mysql/mysql.conf.d/graphql.cnf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
