# [Compliance Audit Finding] PM2 Node Cluster Config: finance (pm2)

Internal security & reliability review raised finding **AUD-3626** for **PM2 Node Cluster Config: finance (pm2)**.

- **Evidence path:** `/etc/pm2/finance.json`
- **Control requirement:** Configuration must explicitly enforce **`8729`**.

**Acceptance Criteria:**
- Audit `/etc/pm2/finance.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
