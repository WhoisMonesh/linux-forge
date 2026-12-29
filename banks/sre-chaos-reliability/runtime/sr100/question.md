# [Compliance Audit Finding] k6 Performance Script: flag (k6)

Internal security & reliability review raised finding **AUD-2549** for **k6 Performance Script: flag (k6)**.

- **Evidence path:** `/opt/loadtest/k6/flag.js`
- **Control requirement:** Configuration must explicitly enforce **`http://localhost/flag`**.

**Acceptance Criteria:**
- Audit `/opt/loadtest/k6/flag.js`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
