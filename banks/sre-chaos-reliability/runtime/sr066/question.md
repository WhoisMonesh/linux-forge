# [Compliance Audit Finding] k6 Performance Script: api (k6)

Internal security & reliability review raised finding **AUD-9042** for **k6 Performance Script: api (k6)**.

- **Evidence path:** `/opt/loadtest/k6/api.js`
- **Control requirement:** Configuration must explicitly enforce **`http://localhost/api`**.

**Acceptance Criteria:**
- Audit `/opt/loadtest/k6/api.js`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
