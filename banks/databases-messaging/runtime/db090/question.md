# [Staging Promotion Blocker] MySQL/MariaDB Tuning: identity (mysql)

Release automation paused promotion for **MySQL/MariaDB Tuning: identity (mysql)** (`DB090`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/mysql/mysql.conf.d/identity.cnf`
- **Validation check:** Expects **`# identity`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/mysql/mysql.conf.d/identity.cnf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
