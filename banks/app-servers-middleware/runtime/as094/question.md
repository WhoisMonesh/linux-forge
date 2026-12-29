# [Change Request] Caddy Reverse Proxy: chat (caddy)

Production change ticket **CR-4064** requires bringing **`Caddy Reverse Proxy: chat (caddy)`** back into baseline compliance.

- **Target config:** `/etc/caddy/sites/chat.caddy`
- **Required state:** Must enforce **`8594`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/caddy/sites/chat.caddy` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
