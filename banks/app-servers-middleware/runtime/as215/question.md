# [Compliance Audit Finding] PM2 Node Cluster Config: checkout (pm2)

Internal security & reliability review raised finding **AUD-5917** for **PM2 Node Cluster Config: checkout (pm2)**.

- **Evidence path:** `/etc/pm2/checkout.json`
- **Control requirement:** Configuration must explicitly enforce **`8715`**.

**Acceptance Criteria:**
- Audit `/etc/pm2/checkout.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
