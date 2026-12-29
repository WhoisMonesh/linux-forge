# [Post-Deploy Regression] Debezium Connector JSON: bill (cdc)

Following the latest release window, canary verification caught a regression on **Debezium Connector JSON: bill (cdc)** (`DA259`).

- **Host / File:** `/opt/data/debezium/bill.json`
- **Expected baseline:** **`cdc-bill`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/debezium/bill.json` without replacing the entire file with a stub.
- Restore **`cdc-bill`** and confirm the configuration parses cleanly.
