# [Compliance Audit Finding] k6 Performance Script: auth (k6)

Internal security & reliability review raised finding **AUD-2999** for **k6 Performance Script: auth (k6)**.

- **Evidence path:** `/opt/loadtest/k6/auth.js`
- **Control requirement:** Configuration must explicitly enforce **`http://localhost/auth`**.

**Acceptance Criteria:**
- Audit `/opt/loadtest/k6/auth.js`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
