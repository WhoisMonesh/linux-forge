# [Change Request] PM2 Node Cluster Config: files (pm2)

Production change ticket **CR-9941** requires bringing **`PM2 Node Cluster Config: files (pm2)`** back into baseline compliance.

- **Target config:** `/etc/pm2/files.json`
- **Required state:** Must enforce **`8728`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/pm2/files.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
