# [Change Request] Caddy Reverse Proxy: checkout (caddy)

Production change ticket **CR-7025** requires bringing **`Caddy Reverse Proxy: checkout (caddy)`** back into baseline compliance.

- **Target config:** `/etc/caddy/sites/checkout.caddy`
- **Required state:** Must enforce **`8595`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/caddy/sites/checkout.caddy` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
