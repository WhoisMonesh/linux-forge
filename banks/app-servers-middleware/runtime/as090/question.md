# [Change Request] Caddy Reverse Proxy: booking (caddy)

Production change ticket **CR-7860** requires bringing **`Caddy Reverse Proxy: booking (caddy)`** back into baseline compliance.

- **Target config:** `/etc/caddy/sites/booking.caddy`
- **Required state:** Must enforce **`8590`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/caddy/sites/booking.caddy` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
