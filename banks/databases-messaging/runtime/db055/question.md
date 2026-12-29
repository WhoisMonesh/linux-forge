# [Staging Promotion Blocker] MySQL/MariaDB Tuning: assets (mysql)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **MySQL/MariaDB Tuning: assets (mysql)** (`DB055`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/mysql/mysql.conf.d/assets.cnf`
- **Validation check:** Expects **`# assets`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/mysql/mysql.conf.d/assets.cnf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
