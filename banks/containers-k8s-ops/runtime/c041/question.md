# [Change Request] Compose Stack Definition: traefik-whoami

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-4390** requires bringing **`Compose Stack Definition: traefik-whoami`** back into baseline compliance.

- **Target config:** `/opt/compose/traefik-whoami/docker-compose.yml`
- **Required state:** Must enforce **`traefik-whoami:`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/compose/traefik-whoami/docker-compose.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
