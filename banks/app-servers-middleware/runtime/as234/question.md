# [Post-Deploy Regression] PM2 Node Cluster Config: gateway (pm2)

Following the latest release window, canary verification caught a regression on **PM2 Node Cluster Config: gateway (pm2)** (`AS234`).

- **Host / File:** `/etc/pm2/gateway.json`
- **Expected baseline:** **`8734`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/pm2/gateway.json` without replacing the entire file with a stub.
- Restore **`8734`** and confirm the configuration parses cleanly.
