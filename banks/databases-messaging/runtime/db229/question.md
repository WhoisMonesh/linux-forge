# [Post-Deploy Regression] Kafka Broker Config: finance (kafka)

Following the latest release window, canary verification caught a regression on **Kafka Broker Config: finance (kafka)** (`DB229`).

- **Host / File:** `/etc/kafka/configs/finance.properties`
- **Expected baseline:** **`log.retention.hours=168`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/kafka/configs/finance.properties` without replacing the entire file with a stub.
- Restore **`log.retention.hours=168`** and confirm the configuration parses cleanly.
