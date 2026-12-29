# [Change Request] Cloudflare Tunnel Ingress: cart (cf)

Production change ticket **CR-3034** requires bringing **`Cloudflare Tunnel Ingress: cart (cf)`** back into baseline compliance.

- **Target config:** `/etc/cloudflared/conf.d/cart.yml`
- **Required state:** Must enforce **`cart.edge.example.com`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/cloudflared/conf.d/cart.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
