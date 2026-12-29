# [Compliance Audit Finding] Prometheus Alert Rule: PostgresDown

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Internal security & reliability review raised finding **AUD-7942** for **Prometheus Alert Rule: PostgresDown**.

- **Evidence path:** `/opt/prometheus/alerts/PostgresDown.yml`
- **Control requirement:** Configuration must explicitly enforce **`alert: PostgresDown`**.

**Acceptance Criteria:**
- Audit `/opt/prometheus/alerts/PostgresDown.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
