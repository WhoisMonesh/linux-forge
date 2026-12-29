# [Compliance Audit Finding] PM2 Node Cluster Config: forum (pm2)

Internal security & reliability review raised finding **AUD-4421** for **PM2 Node Cluster Config: forum (pm2)**.

- **Evidence path:** `/etc/pm2/forum.json`
- **Control requirement:** Configuration must explicitly enforce **`8732`**.

**Acceptance Criteria:**
- Audit `/etc/pm2/forum.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
