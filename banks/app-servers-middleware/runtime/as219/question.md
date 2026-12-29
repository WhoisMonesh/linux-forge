# [Change Request] PM2 Node Cluster Config: dashboard (pm2)

Production change ticket **CR-5004** requires bringing **`PM2 Node Cluster Config: dashboard (pm2)`** back into baseline compliance.

- **Target config:** `/etc/pm2/dashboard.json`
- **Required state:** Must enforce **`8719`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/pm2/dashboard.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
