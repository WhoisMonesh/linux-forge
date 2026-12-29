# [Post-Deploy Regression] Prometheus Alert Rule: KafkaConsumerLag

Following the latest release window, canary verification caught a regression on **Prometheus Alert Rule: KafkaConsumerLag** (`O015`).

- **Host / File:** `/opt/prometheus/alerts/KafkaConsumerLag.yml`
- **Expected baseline:** **`alert: KafkaConsumerLag`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/prometheus/alerts/KafkaConsumerLag.yml` without replacing the entire file with a stub.
- Restore **`alert: KafkaConsumerLag`** and confirm the configuration parses cleanly.
