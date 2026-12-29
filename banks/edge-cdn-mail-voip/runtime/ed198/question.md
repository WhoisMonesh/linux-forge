# [Change Request] Cloudflare Tunnel Ingress: blob (cf)

Production change ticket **CR-2415** requires bringing **`Cloudflare Tunnel Ingress: blob (cf)`** back into baseline compliance.

- **Target config:** `/etc/cloudflared/conf.d/blob.yml`
- **Required state:** Must enforce **`blob.edge.example.com`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/cloudflared/conf.d/blob.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
