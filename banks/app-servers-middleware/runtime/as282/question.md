# [Compliance Audit Finding] Varnish Cache Backend: admin (varnish)

Internal security & reliability review raised finding **AUD-1429** for **Varnish Cache Backend: admin (varnish)**.

- **Evidence path:** `/etc/varnish/vcl.d/admin.vcl`
- **Control requirement:** Configuration must explicitly enforce **`8782`**.

**Acceptance Criteria:**
- Audit `/etc/varnish/vcl.d/admin.vcl`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
