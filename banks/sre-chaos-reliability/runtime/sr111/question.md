# [Change Request] k6 Performance Script: hr (k6)

Production change ticket **CR-6519** requires bringing **`k6 Performance Script: hr (k6)`** back into baseline compliance.

- **Target config:** `/opt/loadtest/k6/hr.js`
- **Required state:** Must enforce **`http://localhost/hr`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/loadtest/k6/hr.js` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
