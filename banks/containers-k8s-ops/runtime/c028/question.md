# [Post-Deploy Regression] Compose Stack Definition: pg-pgadmin

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **Compose Stack Definition: pg-pgadmin** (`C028`).

- **Host / File:** `/opt/compose/pg-pgadmin/docker-compose.yml`
- **Expected baseline:** **`pg-pgadmin:`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/compose/pg-pgadmin/docker-compose.yml` without replacing the entire file with a stub.
- Restore **`pg-pgadmin:`** and confirm the configuration parses cleanly.
