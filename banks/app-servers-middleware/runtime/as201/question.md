# [Change Request] PM2 Node Cluster Config: accounts (pm2)

Production change ticket **CR-1976** requires bringing **`PM2 Node Cluster Config: accounts (pm2)`** back into baseline compliance.

- **Target config:** `/etc/pm2/accounts.json`
- **Required state:** Must enforce **`8701`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/pm2/accounts.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
