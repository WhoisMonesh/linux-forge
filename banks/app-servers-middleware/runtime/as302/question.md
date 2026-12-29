# [Compliance Audit Finding] Varnish Cache Backend: downloads (varnish)

Internal security & reliability review raised finding **AUD-4414** for **Varnish Cache Backend: downloads (varnish)**.

- **Evidence path:** `/etc/varnish/vcl.d/downloads.vcl`
- **Control requirement:** Configuration must explicitly enforce **`8802`**.

**Acceptance Criteria:**
- Audit `/etc/varnish/vcl.d/downloads.vcl`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
