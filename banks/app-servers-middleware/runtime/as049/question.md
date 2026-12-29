# [Change Request] Traefik Dynamic Router: blog (traefik)

Production change ticket **CR-6168** requires bringing **`Traefik Dynamic Router: blog (traefik)`** back into baseline compliance.

- **Target config:** `/etc/traefik/dynamic/blog.yml`
- **Required state:** Must enforce **`8549`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/traefik/dynamic/blog.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
