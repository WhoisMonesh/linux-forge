# [Compliance Audit Finding] k6 Performance Script: batch (k6)

Internal security & reliability review raised finding **AUD-8897** for **k6 Performance Script: batch (k6)**.

- **Evidence path:** `/opt/loadtest/k6/batch.js`
- **Control requirement:** Configuration must explicitly enforce **`http://localhost/batch`**.

**Acceptance Criteria:**
- Audit `/opt/loadtest/k6/batch.js`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
