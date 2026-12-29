# [Change Request] k6 Performance Script: app (k6)

Production change ticket **CR-9940** requires bringing **`k6 Performance Script: app (k6)`** back into baseline compliance.

- **Target config:** `/opt/loadtest/k6/app.js`
- **Required state:** Must enforce **`http://localhost/app`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/loadtest/k6/app.js` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
