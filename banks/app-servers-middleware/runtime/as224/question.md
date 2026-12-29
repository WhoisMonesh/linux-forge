# [Post-Deploy Regression] PM2 Node Cluster Config: erp (pm2)

Following the latest release window, canary verification caught a regression on **PM2 Node Cluster Config: erp (pm2)** (`AS224`).

- **Host / File:** `/etc/pm2/erp.json`
- **Expected baseline:** **`8724`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/pm2/erp.json` without replacing the entire file with a stub.
- Restore **`8724`** and confirm the configuration parses cleanly.
