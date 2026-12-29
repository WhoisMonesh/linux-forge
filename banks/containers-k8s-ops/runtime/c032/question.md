# [Compliance Audit Finding] Compose Stack Definition: elastic-kibana

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-6461** for **Compose Stack Definition: elastic-kibana**.

- **Evidence path:** `/opt/compose/elastic-kibana/docker-compose.yml`
- **Control requirement:** Configuration must explicitly enforce **`elastic-kibana:`**.

**Acceptance Criteria:**
- Audit `/opt/compose/elastic-kibana/docker-compose.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
