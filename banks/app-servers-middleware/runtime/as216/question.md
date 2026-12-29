# [Compliance Audit Finding] PM2 Node Cluster Config: cms (pm2)

Internal security & reliability review raised finding **AUD-1345** for **PM2 Node Cluster Config: cms (pm2)**.

- **Evidence path:** `/etc/pm2/cms.json`
- **Control requirement:** Configuration must explicitly enforce **`8716`**.

**Acceptance Criteria:**
- Audit `/etc/pm2/cms.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
