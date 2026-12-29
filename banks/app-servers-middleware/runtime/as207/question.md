# [Compliance Audit Finding] PM2 Node Cluster Config: auth (pm2)

Internal security & reliability review raised finding **AUD-3658** for **PM2 Node Cluster Config: auth (pm2)**.

- **Evidence path:** `/etc/pm2/auth.json`
- **Control requirement:** Configuration must explicitly enforce **`8707`**.

**Acceptance Criteria:**
- Audit `/etc/pm2/auth.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
