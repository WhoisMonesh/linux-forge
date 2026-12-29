# [Compliance Audit Finding] Compose Stack Definition: loki-promtail

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-3144** for **Compose Stack Definition: loki-promtail**.

- **Evidence path:** `/opt/compose/loki-promtail/docker-compose.yml`
- **Control requirement:** Configuration must explicitly enforce **`loki-promtail:`**.

**Acceptance Criteria:**
- Audit `/opt/compose/loki-promtail/docker-compose.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
