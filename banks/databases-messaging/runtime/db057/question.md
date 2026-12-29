# [Staging Promotion Blocker] MySQL/MariaDB Tuning: auth (mysql)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **MySQL/MariaDB Tuning: auth (mysql)** (`DB057`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/mysql/mysql.conf.d/auth.cnf`
- **Validation check:** Expects **`# auth`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/mysql/mysql.conf.d/auth.cnf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
