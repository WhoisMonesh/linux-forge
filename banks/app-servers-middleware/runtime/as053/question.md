# [Change Request] Traefik Dynamic Router: cdn (traefik)

Production change ticket **CR-9738** requires bringing **`Traefik Dynamic Router: cdn (traefik)`** back into baseline compliance.

- **Target config:** `/etc/traefik/dynamic/cdn.yml`
- **Required state:** Must enforce **`8553`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/traefik/dynamic/cdn.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
