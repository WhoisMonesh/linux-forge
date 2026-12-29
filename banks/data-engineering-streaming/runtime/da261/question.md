# [Post-Deploy Regression] Debezium Connector JSON: boot (cdc)

Following the latest release window, canary verification caught a regression on **Debezium Connector JSON: boot (cdc)** (`DA261`).

- **Host / File:** `/opt/data/debezium/boot.json`
- **Expected baseline:** **`cdc-boot`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/debezium/boot.json` without replacing the entire file with a stub.
- Restore **`cdc-boot`** and confirm the configuration parses cleanly.
