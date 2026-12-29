# [Post-Deploy Regression] Prometheus Alert Rule: PostgresConnectionsHigh

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Following the latest release window, canary verification caught a regression on **Prometheus Alert Rule: PostgresConnectionsHigh** (`O010`).

- **Host / File:** `/opt/prometheus/alerts/PostgresConnectionsHigh.yml`
- **Expected baseline:** **`alert: PostgresConnectionsHigh`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/prometheus/alerts/PostgresConnectionsHigh.yml` without replacing the entire file with a stub.
- Restore **`alert: PostgresConnectionsHigh`** and confirm the configuration parses cleanly.
