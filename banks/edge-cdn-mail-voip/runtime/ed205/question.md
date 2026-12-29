# [Change Request] Cloudflare Tunnel Ingress: cert (cf)

Production change ticket **CR-9644** requires bringing **`Cloudflare Tunnel Ingress: cert (cf)`** back into baseline compliance.

- **Target config:** `/etc/cloudflared/conf.d/cert.yml`
- **Required state:** Must enforce **`cert.edge.example.com`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/cloudflared/conf.d/cert.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
