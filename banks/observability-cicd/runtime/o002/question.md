# [Post-Deploy Regression] Prometheus Alert Rule: HighMemoryUsage

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Following the latest release window, canary verification caught a regression on **Prometheus Alert Rule: HighMemoryUsage** (`O002`).

- **Host / File:** `/opt/prometheus/alerts/HighMemoryUsage.yml`
- **Expected baseline:** **`alert: HighMemoryUsage`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/prometheus/alerts/HighMemoryUsage.yml` without replacing the entire file with a stub.
- Restore **`alert: HighMemoryUsage`** and confirm the configuration parses cleanly.
