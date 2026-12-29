# [Change Request] k6 Performance Script: calc (k6)

Production change ticket **CR-1869** requires bringing **`k6 Performance Script: calc (k6)`** back into baseline compliance.

- **Target config:** `/opt/loadtest/k6/calc.js`
- **Required state:** Must enforce **`http://localhost/calc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/loadtest/k6/calc.js` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
