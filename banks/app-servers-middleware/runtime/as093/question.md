# [Change Request] Caddy Reverse Proxy: cdn (caddy)

Production change ticket **CR-6452** requires bringing **`Caddy Reverse Proxy: cdn (caddy)`** back into baseline compliance.

- **Target config:** `/etc/caddy/sites/cdn.caddy`
- **Required state:** Must enforce **`8593`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/caddy/sites/cdn.caddy` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
