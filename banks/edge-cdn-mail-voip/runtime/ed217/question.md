# [Change Request] Cloudflare Tunnel Ingress: edge (cf)

Production change ticket **CR-3401** requires bringing **`Cloudflare Tunnel Ingress: edge (cf)`** back into baseline compliance.

- **Target config:** `/etc/cloudflared/conf.d/edge.yml`
- **Required state:** Must enforce **`edge.edge.example.com`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/cloudflared/conf.d/edge.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
