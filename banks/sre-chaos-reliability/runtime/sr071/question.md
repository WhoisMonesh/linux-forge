# [Compliance Audit Finding] k6 Performance Script: bak (k6)

Internal security & reliability review raised finding **AUD-2971** for **k6 Performance Script: bak (k6)**.

- **Evidence path:** `/opt/loadtest/k6/bak.js`
- **Control requirement:** Configuration must explicitly enforce **`http://localhost/bak`**.

**Acceptance Criteria:**
- Audit `/opt/loadtest/k6/bak.js`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
