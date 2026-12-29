# [Compliance Audit Finding] k6 Performance Script: kiosk (k6)

Internal security & reliability review raised finding **AUD-9671** for **k6 Performance Script: kiosk (k6)**.

- **Evidence path:** `/opt/loadtest/k6/kiosk.js`
- **Control requirement:** Configuration must explicitly enforce **`http://localhost/kiosk`**.

**Acceptance Criteria:**
- Audit `/opt/loadtest/k6/kiosk.js`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
