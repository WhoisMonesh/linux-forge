# [Post-Deploy Regression] Elasticsearch Config: flags (elastic)

Following the latest release window, canary verification caught a regression on **Elasticsearch Config: flags (elastic)** (`DB280`).

- **Host / File:** `/etc/elasticsearch/conf.d/flags.yml`
- **Expected baseline:** **`network.host: 127.0.0.1`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/elasticsearch/conf.d/flags.yml` without replacing the entire file with a stub.
- Restore **`network.host: 127.0.0.1`** and confirm the configuration parses cleanly.
