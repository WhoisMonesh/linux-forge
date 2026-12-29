# [Post-Deploy Regression] PostgreSQL Tuning: catalog (postgres)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **PostgreSQL Tuning: catalog (postgres)** (`DB012`).

- **Host / File:** `/etc/postgresql/16/main/conf.d/catalog.conf`
- **Expected baseline:** **`max_connections = 200`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/postgresql/16/main/conf.d/catalog.conf` without replacing the entire file with a stub.
- Restore **`max_connections = 200`** and confirm the configuration parses cleanly.
