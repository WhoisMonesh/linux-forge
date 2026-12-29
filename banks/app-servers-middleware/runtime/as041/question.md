# [Change Request] Traefik Dynamic Router: accounts (traefik)

Production change ticket **CR-9109** requires bringing **`Traefik Dynamic Router: accounts (traefik)`** back into baseline compliance.

- **Target config:** `/etc/traefik/dynamic/accounts.yml`
- **Required state:** Must enforce **`8541`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/traefik/dynamic/accounts.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
