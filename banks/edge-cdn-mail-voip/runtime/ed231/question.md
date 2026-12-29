# [Compliance Audit Finding] Cloudflare Tunnel Ingress: grpc (cf)

Internal security & reliability review raised finding **AUD-5312** for **Cloudflare Tunnel Ingress: grpc (cf)**.

- **Evidence path:** `/etc/cloudflared/conf.d/grpc.yml`
- **Control requirement:** Configuration must explicitly enforce **`grpc.edge.example.com`**.

**Acceptance Criteria:**
- Audit `/etc/cloudflared/conf.d/grpc.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
