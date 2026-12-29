# [Compliance Audit Finding] Varnish Cache Backend: dashboard (varnish)

Internal security & reliability review raised finding **AUD-1642** for **Varnish Cache Backend: dashboard (varnish)**.

- **Evidence path:** `/etc/varnish/vcl.d/dashboard.vcl`
- **Control requirement:** Configuration must explicitly enforce **`8799`**.

**Acceptance Criteria:**
- Audit `/etc/varnish/vcl.d/dashboard.vcl`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
