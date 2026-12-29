# [Compliance Audit Finding] Varnish Cache Backend: gateway (varnish)

Internal security & reliability review raised finding **AUD-2486** for **Varnish Cache Backend: gateway (varnish)**.

- **Evidence path:** `/etc/varnish/vcl.d/gateway.vcl`
- **Control requirement:** Configuration must explicitly enforce **`8814`**.

**Acceptance Criteria:**
- Audit `/etc/varnish/vcl.d/gateway.vcl`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
