# [Change Request] k6 Performance Script: cli (k6)

Production change ticket **CR-1034** requires bringing **`k6 Performance Script: cli (k6)`** back into baseline compliance.

- **Target config:** `/opt/loadtest/k6/cli.js`
- **Required state:** Must enforce **`http://localhost/cli`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/loadtest/k6/cli.js` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
