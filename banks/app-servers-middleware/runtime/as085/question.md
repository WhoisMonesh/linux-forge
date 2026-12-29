# [Change Request] Caddy Reverse Proxy: assets (caddy)

Production change ticket **CR-6159** requires bringing **`Caddy Reverse Proxy: assets (caddy)`** back into baseline compliance.

- **Target config:** `/etc/caddy/sites/assets.caddy`
- **Required state:** Must enforce **`8585`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/caddy/sites/assets.caddy` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
