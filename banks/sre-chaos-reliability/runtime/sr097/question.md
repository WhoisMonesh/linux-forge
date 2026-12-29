# [Change Request] k6 Performance Script: fed (k6)

Production change ticket **CR-3918** requires bringing **`k6 Performance Script: fed (k6)`** back into baseline compliance.

- **Target config:** `/opt/loadtest/k6/fed.js`
- **Required state:** Must enforce **`http://localhost/fed`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/loadtest/k6/fed.js` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
