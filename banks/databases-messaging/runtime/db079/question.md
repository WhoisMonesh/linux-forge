# [Staging Promotion Blocker] MySQL/MariaDB Tuning: finance (mysql)

Release automation paused promotion for **MySQL/MariaDB Tuning: finance (mysql)** (`DB079`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/mysql/mysql.conf.d/finance.cnf`
- **Validation check:** Expects **`# finance`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/mysql/mysql.conf.d/finance.cnf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
