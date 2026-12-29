# [Post-Deploy Regression] Debezium Connector JSON: exp (cdc)

Following the latest release window, canary verification caught a regression on **Debezium Connector JSON: exp (cdc)** (`DA282`).

- **Host / File:** `/opt/data/debezium/exp.json`
- **Expected baseline:** **`cdc-exp`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/debezium/exp.json` without replacing the entire file with a stub.
- Restore **`cdc-exp`** and confirm the configuration parses cleanly.
