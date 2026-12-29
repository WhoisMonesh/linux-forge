# [Post-Deploy Regression] Debezium Connector JSON: cdn (cdc)

Following the latest release window, canary verification caught a regression on **Debezium Connector JSON: cdn (cdc)** (`DA266`).

- **Host / File:** `/opt/data/debezium/cdn.json`
- **Expected baseline:** **`cdc-cdn`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/debezium/cdn.json` without replacing the entire file with a stub.
- Restore **`cdc-cdn`** and confirm the configuration parses cleanly.
