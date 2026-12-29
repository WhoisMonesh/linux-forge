# [Compliance Audit Finding] Compose Stack Definition: next-fastapi

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-2982** for **Compose Stack Definition: next-fastapi**.

- **Evidence path:** `/opt/compose/next-fastapi/docker-compose.yml`
- **Control requirement:** Configuration must explicitly enforce **`next-fastapi:`**.

**Acceptance Criteria:**
- Audit `/opt/compose/next-fastapi/docker-compose.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
