# [Staging Promotion Blocker] Kafka Broker Config: checkout (kafka)

Release automation paused promotion for **Kafka Broker Config: checkout (kafka)** (`DB215`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/kafka/configs/checkout.properties`
- **Validation check:** Expects **`log.retention.hours=168`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/kafka/configs/checkout.properties` in place.
- Re-verify the updated file contents and ensure no stale value remains.
