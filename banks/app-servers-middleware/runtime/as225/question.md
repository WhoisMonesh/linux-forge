# [Compliance Audit Finding] PM2 Node Cluster Config: events (pm2)

Internal security & reliability review raised finding **AUD-8854** for **PM2 Node Cluster Config: events (pm2)**.

- **Evidence path:** `/etc/pm2/events.json`
- **Control requirement:** Configuration must explicitly enforce **`8725`**.

**Acceptance Criteria:**
- Audit `/etc/pm2/events.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
