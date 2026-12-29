# [Change Request] PM2 Node Cluster Config: grpc (pm2)

Production change ticket **CR-8296** requires bringing **`PM2 Node Cluster Config: grpc (pm2)`** back into baseline compliance.

- **Target config:** `/etc/pm2/grpc.json`
- **Required state:** Must enforce **`8737`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/pm2/grpc.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
