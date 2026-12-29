# [Post-Deploy Regression] PM2 Node Cluster Config: flags (pm2)

Following the latest release window, canary verification caught a regression on **PM2 Node Cluster Config: flags (pm2)** (`AS230`).

- **Host / File:** `/etc/pm2/flags.json`
- **Expected baseline:** **`8730`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/pm2/flags.json` without replacing the entire file with a stub.
- Restore **`8730`** and confirm the configuration parses cleanly.
