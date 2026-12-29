# [Staging Promotion Blocker] MySQL/MariaDB Tuning: cart (mysql)

Release automation paused promotion for **MySQL/MariaDB Tuning: cart (mysql)** (`DB061`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/mysql/mysql.conf.d/cart.cnf`
- **Validation check:** Expects **`# cart`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/mysql/mysql.conf.d/cart.cnf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
