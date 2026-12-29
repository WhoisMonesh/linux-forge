# [Change Request] Kafka Broker Config: gateway (kafka)

Production change ticket **CR-3598** requires bringing **`Kafka Broker Config: gateway (kafka)`** back into baseline compliance.

- **Target config:** `/etc/kafka/configs/gateway.properties`
- **Required state:** Must enforce **`log.retention.hours=168`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/kafka/configs/gateway.properties` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
