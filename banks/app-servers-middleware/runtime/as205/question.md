# [Post-Deploy Regression] PM2 Node Cluster Config: assets (pm2)

Following the latest release window, canary verification caught a regression on **PM2 Node Cluster Config: assets (pm2)** (`AS205`).

- **Host / File:** `/etc/pm2/assets.json`
- **Expected baseline:** **`8705`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/pm2/assets.json` without replacing the entire file with a stub.
- Restore **`8705`** and confirm the configuration parses cleanly.
