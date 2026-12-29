# [Change Request] Traefik Dynamic Router: events (traefik)

Production change ticket **CR-9188** requires bringing **`Traefik Dynamic Router: events (traefik)`** back into baseline compliance.

- **Target config:** `/etc/traefik/dynamic/events.yml`
- **Required state:** Must enforce **`8565`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/traefik/dynamic/events.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
