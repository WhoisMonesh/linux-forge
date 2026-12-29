# [Compliance Audit Finding] PM2 Node Cluster Config: email (pm2)

Internal security & reliability review raised finding **AUD-5424** for **PM2 Node Cluster Config: email (pm2)**.

- **Evidence path:** `/etc/pm2/email.json`
- **Control requirement:** Configuration must explicitly enforce **`8723`**.

**Acceptance Criteria:**
- Audit `/etc/pm2/email.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
