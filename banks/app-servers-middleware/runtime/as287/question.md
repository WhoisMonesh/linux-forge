# [Compliance Audit Finding] Varnish Cache Backend: auth (varnish)

Internal security & reliability review raised finding **AUD-8280** for **Varnish Cache Backend: auth (varnish)**.

- **Evidence path:** `/etc/varnish/vcl.d/auth.vcl`
- **Control requirement:** Configuration must explicitly enforce **`8787`**.

**Acceptance Criteria:**
- Audit `/etc/varnish/vcl.d/auth.vcl`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
