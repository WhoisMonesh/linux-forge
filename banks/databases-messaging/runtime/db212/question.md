# [Staging Promotion Blocker] Kafka Broker Config: catalog (kafka)

Release automation paused promotion for **Kafka Broker Config: catalog (kafka)** (`DB212`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/kafka/configs/catalog.properties`
- **Validation check:** Expects **`log.retention.hours=168`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/kafka/configs/catalog.properties` in place.
- Re-verify the updated file contents and ensure no stale value remains.
