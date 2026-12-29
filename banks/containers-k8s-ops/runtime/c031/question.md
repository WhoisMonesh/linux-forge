# [Compliance Audit Finding] Compose Stack Definition: kafka-zk

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-9839** for **Compose Stack Definition: kafka-zk**.

- **Evidence path:** `/opt/compose/kafka-zk/docker-compose.yml`
- **Control requirement:** Configuration must explicitly enforce **`kafka-zk:`**.

**Acceptance Criteria:**
- Audit `/opt/compose/kafka-zk/docker-compose.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
