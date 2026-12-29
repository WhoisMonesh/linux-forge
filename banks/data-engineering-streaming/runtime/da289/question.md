# [Post-Deploy Regression] Debezium Connector JSON: fw (cdc)

Following the latest release window, canary verification caught a regression on **Debezium Connector JSON: fw (cdc)** (`DA289`).

- **Host / File:** `/opt/data/debezium/fw.json`
- **Expected baseline:** **`cdc-fw`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/debezium/fw.json` without replacing the entire file with a stub.
- Restore **`cdc-fw`** and confirm the configuration parses cleanly.
