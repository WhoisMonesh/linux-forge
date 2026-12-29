# [Post-Deploy Regression] Compose Stack Definition: keycloak-pg

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **Compose Stack Definition: keycloak-pg** (`C040`).

- **Host / File:** `/opt/compose/keycloak-pg/docker-compose.yml`
- **Expected baseline:** **`keycloak-pg:`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/compose/keycloak-pg/docker-compose.yml` without replacing the entire file with a stub.
- Restore **`keycloak-pg:`** and confirm the configuration parses cleanly.
