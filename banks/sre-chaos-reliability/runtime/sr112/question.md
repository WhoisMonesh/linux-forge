# [Compliance Audit Finding] k6 Performance Script: iam (k6)

Internal security & reliability review raised finding **AUD-2369** for **k6 Performance Script: iam (k6)**.

- **Evidence path:** `/opt/loadtest/k6/iam.js`
- **Control requirement:** Configuration must explicitly enforce **`http://localhost/iam`**.

**Acceptance Criteria:**
- Audit `/opt/loadtest/k6/iam.js`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
