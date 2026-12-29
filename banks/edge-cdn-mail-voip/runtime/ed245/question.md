# [Change Request] Cloudflare Tunnel Ingress: mail (cf)

Production change ticket **CR-1366** requires bringing **`Cloudflare Tunnel Ingress: mail (cf)`** back into baseline compliance.

- **Target config:** `/etc/cloudflared/conf.d/mail.yml`
- **Required state:** Must enforce **`mail.edge.example.com`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/cloudflared/conf.d/mail.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
