# [Staging Promotion Blocker] MySQL/MariaDB Tuning: hr (mysql)

Release automation paused promotion for **MySQL/MariaDB Tuning: hr (mysql)** (`DB089`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/mysql/mysql.conf.d/hr.cnf`
- **Validation check:** Expects **`# hr`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/mysql/mysql.conf.d/hr.cnf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
