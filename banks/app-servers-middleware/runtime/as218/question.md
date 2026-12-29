# [Change Request] PM2 Node Cluster Config: crm (pm2)

Production change ticket **CR-7943** requires bringing **`PM2 Node Cluster Config: crm (pm2)`** back into baseline compliance.

- **Target config:** `/etc/pm2/crm.json`
- **Required state:** Must enforce **`8718`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/pm2/crm.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
