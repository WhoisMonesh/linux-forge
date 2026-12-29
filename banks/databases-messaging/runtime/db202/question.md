# [Change Request] Kafka Broker Config: admin (kafka)

Production change ticket **CR-4578** requires bringing **`Kafka Broker Config: admin (kafka)`** back into baseline compliance.

- **Target config:** `/etc/kafka/configs/admin.properties`
- **Required state:** Must enforce **`log.retention.hours=168`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/kafka/configs/admin.properties` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
