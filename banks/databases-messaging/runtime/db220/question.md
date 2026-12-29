# [Post-Deploy Regression] Kafka Broker Config: data (kafka)

Following the latest release window, canary verification caught a regression on **Kafka Broker Config: data (kafka)** (`DB220`).

- **Host / File:** `/etc/kafka/configs/data.properties`
- **Expected baseline:** **`log.retention.hours=168`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/kafka/configs/data.properties` without replacing the entire file with a stub.
- Restore **`log.retention.hours=168`** and confirm the configuration parses cleanly.
