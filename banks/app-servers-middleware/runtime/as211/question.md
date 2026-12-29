# [Compliance Audit Finding] PM2 Node Cluster Config: cart (pm2)

Internal security & reliability review raised finding **AUD-9684** for **PM2 Node Cluster Config: cart (pm2)**.

- **Evidence path:** `/etc/pm2/cart.json`
- **Control requirement:** Configuration must explicitly enforce **`8711`**.

**Acceptance Criteria:**
- Audit `/etc/pm2/cart.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
