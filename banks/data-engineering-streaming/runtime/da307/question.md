# [Post-Deploy Regression] Debezium Connector JSON: mail (cdc)

Following the latest release window, canary verification caught a regression on **Debezium Connector JSON: mail (cdc)** (`DA307`).

- **Host / File:** `/opt/data/debezium/mail.json`
- **Expected baseline:** **`cdc-mail`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/debezium/mail.json` without replacing the entire file with a stub.
- Restore **`cdc-mail`** and confirm the configuration parses cleanly.
