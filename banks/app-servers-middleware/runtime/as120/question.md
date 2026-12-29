# [Change Request] Caddy Reverse Proxy: identity (caddy)

Production change ticket **CR-1631** requires bringing **`Caddy Reverse Proxy: identity (caddy)`** back into baseline compliance.

- **Target config:** `/etc/caddy/sites/identity.caddy`
- **Required state:** Must enforce **`8620`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/caddy/sites/identity.caddy` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
