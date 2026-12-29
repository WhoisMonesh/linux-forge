# [Change Request] Traefik Dynamic Router: catalog (traefik)

Production change ticket **CR-9578** requires bringing **`Traefik Dynamic Router: catalog (traefik)`** back into baseline compliance.

- **Target config:** `/etc/traefik/dynamic/catalog.yml`
- **Required state:** Must enforce **`8552`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/traefik/dynamic/catalog.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
