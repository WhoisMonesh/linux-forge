# [Post-Deploy Regression] Debezium Connector JSON: dns (cdc)

Following the latest release window, canary verification caught a regression on **Debezium Connector JSON: dns (cdc)** (`DA277`).

- **Host / File:** `/opt/data/debezium/dns.json`
- **Expected baseline:** **`cdc-dns`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/debezium/dns.json` without replacing the entire file with a stub.
- Restore **`cdc-dns`** and confirm the configuration parses cleanly.
