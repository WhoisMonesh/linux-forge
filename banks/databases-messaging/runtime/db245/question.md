# [Staging Promotion Blocker] Kafka Broker Config: jobs (kafka)

Release automation paused promotion for **Kafka Broker Config: jobs (kafka)** (`DB245`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/kafka/configs/jobs.properties`
- **Validation check:** Expects **`log.retention.hours=168`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/kafka/configs/jobs.properties` in place.
- Re-verify the updated file contents and ensure no stale value remains.
