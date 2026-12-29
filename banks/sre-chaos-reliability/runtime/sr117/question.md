# [Compliance Audit Finding] k6 Performance Script: job (k6)

Internal security & reliability review raised finding **AUD-4217** for **k6 Performance Script: job (k6)**.

- **Evidence path:** `/opt/loadtest/k6/job.js`
- **Control requirement:** Configuration must explicitly enforce **`http://localhost/job`**.

**Acceptance Criteria:**
- Audit `/opt/loadtest/k6/job.js`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
