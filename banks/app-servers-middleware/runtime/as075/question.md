# [Change Request] Traefik Dynamic Router: geo (traefik)

Production change ticket **CR-7878** requires bringing **`Traefik Dynamic Router: geo (traefik)`** back into baseline compliance.

- **Target config:** `/etc/traefik/dynamic/geo.yml`
- **Required state:** Must enforce **`8575`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/traefik/dynamic/geo.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
