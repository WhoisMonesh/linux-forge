# [Change Request] Compose Stack Definition: mongo-express

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-2146** requires bringing **`Compose Stack Definition: mongo-express`** back into baseline compliance.

- **Target config:** `/opt/compose/mongo-express/docker-compose.yml`
- **Required state:** Must enforce **`mongo-express:`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/compose/mongo-express/docker-compose.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
