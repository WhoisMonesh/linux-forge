# [Post-Deploy Regression] Elasticsearch Config: catalog (elastic)

Following the latest release window, canary verification caught a regression on **Elasticsearch Config: catalog (elastic)** (`DB262`).

- **Host / File:** `/etc/elasticsearch/conf.d/catalog.yml`
- **Expected baseline:** **`network.host: 127.0.0.1`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/elasticsearch/conf.d/catalog.yml` without replacing the entire file with a stub.
- Restore **`network.host: 127.0.0.1`** and confirm the configuration parses cleanly.
