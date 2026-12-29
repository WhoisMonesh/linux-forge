# [Staging Promotion Blocker] Kafka Broker Config: cms (kafka)

Release automation paused promotion for **Kafka Broker Config: cms (kafka)** (`DB216`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/kafka/configs/cms.properties`
- **Validation check:** Expects **`log.retention.hours=168`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/kafka/configs/cms.properties` in place.
- Re-verify the updated file contents and ensure no stale value remains.
