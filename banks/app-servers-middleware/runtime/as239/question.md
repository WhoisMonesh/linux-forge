# [Post-Deploy Regression] PM2 Node Cluster Config: hr (pm2)

Following the latest release window, canary verification caught a regression on **PM2 Node Cluster Config: hr (pm2)** (`AS239`).

- **Host / File:** `/etc/pm2/hr.json`
- **Expected baseline:** **`8739`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/pm2/hr.json` without replacing the entire file with a stub.
- Restore **`8739`** and confirm the configuration parses cleanly.
