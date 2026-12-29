# [Change Request] Kafka Broker Config: erp (kafka)

Production change ticket **CR-8142** requires bringing **`Kafka Broker Config: erp (kafka)`** back into baseline compliance.

- **Target config:** `/etc/kafka/configs/erp.properties`
- **Required state:** Must enforce **`log.retention.hours=168`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/kafka/configs/erp.properties` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
