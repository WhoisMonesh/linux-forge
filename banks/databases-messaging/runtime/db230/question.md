# [SEV-2 Alert] Kafka Broker Config: flags (kafka)

Automated health checks flagged **Kafka Broker Config: flags (kafka)** (`DB230`) after a routine config audit.

- **Affected file:** `/etc/kafka/configs/flags.properties`
- **Symptom:** Service compliance verification failed because the expected setting **`log.retention.hours=168`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/kafka/configs/flags.properties` and remediate the faulty directive so **`log.retention.hours=168`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
