# [Change Request] PM2 Node Cluster Config: geo (pm2)

Production change ticket **CR-5627** requires bringing **`PM2 Node Cluster Config: geo (pm2)`** back into baseline compliance.

- **Target config:** `/etc/pm2/geo.json`
- **Required state:** Must enforce **`8735`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/pm2/geo.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
