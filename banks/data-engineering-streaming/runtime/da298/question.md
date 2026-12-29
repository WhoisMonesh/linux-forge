# [Post-Deploy Regression] Debezium Connector JSON: iam (cdc)

Following the latest release window, canary verification caught a regression on **Debezium Connector JSON: iam (cdc)** (`DA298`).

- **Host / File:** `/opt/data/debezium/iam.json`
- **Expected baseline:** **`cdc-iam`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/debezium/iam.json` without replacing the entire file with a stub.
- Restore **`cdc-iam`** and confirm the configuration parses cleanly.
