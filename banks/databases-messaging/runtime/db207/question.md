# [Change Request] Kafka Broker Config: auth (kafka)

Production change ticket **CR-8122** requires bringing **`Kafka Broker Config: auth (kafka)`** back into baseline compliance.

- **Target config:** `/etc/kafka/configs/auth.properties`
- **Required state:** Must enforce **`log.retention.hours=168`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/kafka/configs/auth.properties` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
