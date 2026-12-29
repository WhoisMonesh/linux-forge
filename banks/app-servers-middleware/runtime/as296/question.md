# [Compliance Audit Finding] Varnish Cache Backend: cms (varnish)

Internal security & reliability review raised finding **AUD-4065** for **Varnish Cache Backend: cms (varnish)**.

- **Evidence path:** `/etc/varnish/vcl.d/cms.vcl`
- **Control requirement:** Configuration must explicitly enforce **`8796`**.

**Acceptance Criteria:**
- Audit `/etc/varnish/vcl.d/cms.vcl`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
