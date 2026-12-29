# [SEV-2 Alert] Kafka Broker Config: hr (kafka)

Automated health checks flagged **Kafka Broker Config: hr (kafka)** (`DB239`) after a routine config audit.

- **Affected file:** `/etc/kafka/configs/hr.properties`
- **Symptom:** Service compliance verification failed because the expected setting **`log.retention.hours=168`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/kafka/configs/hr.properties` and remediate the faulty directive so **`log.retention.hours=168`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
