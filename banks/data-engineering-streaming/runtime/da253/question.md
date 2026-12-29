# [Post-Deploy Regression] Debezium Connector JSON: app (cdc)

Following the latest release window, canary verification caught a regression on **Debezium Connector JSON: app (cdc)** (`DA253`).

- **Host / File:** `/opt/data/debezium/app.json`
- **Expected baseline:** **`cdc-app`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/debezium/app.json` without replacing the entire file with a stub.
- Restore **`cdc-app`** and confirm the configuration parses cleanly.
