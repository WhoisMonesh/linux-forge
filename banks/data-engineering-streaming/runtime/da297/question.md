# [Post-Deploy Regression] Debezium Connector JSON: hr (cdc)

Following the latest release window, canary verification caught a regression on **Debezium Connector JSON: hr (cdc)** (`DA297`).

- **Host / File:** `/opt/data/debezium/hr.json`
- **Expected baseline:** **`cdc-hr`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/debezium/hr.json` without replacing the entire file with a stub.
- Restore **`cdc-hr`** and confirm the configuration parses cleanly.
