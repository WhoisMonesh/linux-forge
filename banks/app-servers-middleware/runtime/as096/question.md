# [Change Request] Caddy Reverse Proxy: cms (caddy)

Production change ticket **CR-1069** requires bringing **`Caddy Reverse Proxy: cms (caddy)`** back into baseline compliance.

- **Target config:** `/etc/caddy/sites/cms.caddy`
- **Required state:** Must enforce **`8596`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/caddy/sites/cms.caddy` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
