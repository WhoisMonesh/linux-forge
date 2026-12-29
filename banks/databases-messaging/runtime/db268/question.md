# [Post-Deploy Regression] Elasticsearch Config: crm (elastic)

Following the latest release window, canary verification caught a regression on **Elasticsearch Config: crm (elastic)** (`DB268`).

- **Host / File:** `/etc/elasticsearch/conf.d/crm.yml`
- **Expected baseline:** **`network.host: 127.0.0.1`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/elasticsearch/conf.d/crm.yml` without replacing the entire file with a stub.
- Restore **`network.host: 127.0.0.1`** and confirm the configuration parses cleanly.
