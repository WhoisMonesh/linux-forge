# [Post-Deploy Regression] Debezium Connector JSON: cms (cdc)

Following the latest release window, canary verification caught a regression on **Debezium Connector JSON: cms (cdc)** (`DA271`).

- **Host / File:** `/opt/data/debezium/cms.json`
- **Expected baseline:** **`cdc-cms`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/debezium/cms.json` without replacing the entire file with a stub.
- Restore **`cdc-cms`** and confirm the configuration parses cleanly.
