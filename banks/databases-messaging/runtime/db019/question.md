# [Staging Promotion Blocker] PostgreSQL Tuning: dashboard (postgres)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **PostgreSQL Tuning: dashboard (postgres)** (`DB019`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/postgresql/16/main/conf.d/dashboard.conf`
- **Validation check:** Expects **`max_connections = 200`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/postgresql/16/main/conf.d/dashboard.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
