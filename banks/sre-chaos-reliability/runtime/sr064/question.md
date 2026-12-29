# [Compliance Audit Finding] k6 Performance Script: adm (k6)

Internal security & reliability review raised finding **AUD-6267** for **k6 Performance Script: adm (k6)**.

- **Evidence path:** `/opt/loadtest/k6/adm.js`
- **Control requirement:** Configuration must explicitly enforce **`http://localhost/adm`**.

**Acceptance Criteria:**
- Audit `/opt/loadtest/k6/adm.js`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
