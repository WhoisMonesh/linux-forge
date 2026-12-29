# [Compliance Audit Finding] k6 Performance Script: img (k6)

Internal security & reliability review raised finding **AUD-9783** for **k6 Performance Script: img (k6)**.

- **Evidence path:** `/opt/loadtest/k6/img.js`
- **Control requirement:** Configuration must explicitly enforce **`http://localhost/img`**.

**Acceptance Criteria:**
- Audit `/opt/loadtest/k6/img.js`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
