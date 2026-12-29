# [Change Request] k6 Performance Script: edge (k6)

Production change ticket **CR-5575** requires bringing **`k6 Performance Script: edge (k6)`** back into baseline compliance.

- **Target config:** `/opt/loadtest/k6/edge.js`
- **Required state:** Must enforce **`http://localhost/edge`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/loadtest/k6/edge.js` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
