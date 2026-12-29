# [Change Request] Cloudflare Tunnel Ingress: dns (cf)

Production change ticket **CR-5862** requires bringing **`Cloudflare Tunnel Ingress: dns (cf)`** back into baseline compliance.

- **Target config:** `/etc/cloudflared/conf.d/dns.yml`
- **Required state:** Must enforce **`dns.edge.example.com`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/cloudflared/conf.d/dns.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
