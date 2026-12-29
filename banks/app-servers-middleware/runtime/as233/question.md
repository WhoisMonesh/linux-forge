# [Change Request] PM2 Node Cluster Config: fraud (pm2)

Production change ticket **CR-1639** requires bringing **`PM2 Node Cluster Config: fraud (pm2)`** back into baseline compliance.

- **Target config:** `/etc/pm2/fraud.json`
- **Required state:** Must enforce **`8733`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/pm2/fraud.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
