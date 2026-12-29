# [Change Request] Cloudflare Tunnel Ingress: bus (cf)

Production change ticket **CR-7759** requires bringing **`Cloudflare Tunnel Ingress: bus (cf)`** back into baseline compliance.

- **Target config:** `/etc/cloudflared/conf.d/bus.yml`
- **Required state:** Must enforce **`bus.edge.example.com`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/cloudflared/conf.d/bus.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
