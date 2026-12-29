# [Change Request] Cloudflare Tunnel Ingress: api (cf)

Production change ticket **CR-3171** requires bringing **`Cloudflare Tunnel Ingress: api (cf)`** back into baseline compliance.

- **Target config:** `/etc/cloudflared/conf.d/api.yml`
- **Required state:** Must enforce **`api.edge.example.com`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/cloudflared/conf.d/api.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
