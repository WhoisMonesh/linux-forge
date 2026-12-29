# [Change Request] Kafka Broker Config: cdn (kafka)

Production change ticket **CR-2364** requires bringing **`Kafka Broker Config: cdn (kafka)`** back into baseline compliance.

- **Target config:** `/etc/kafka/configs/cdn.properties`
- **Required state:** Must enforce **`log.retention.hours=168`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/kafka/configs/cdn.properties` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
