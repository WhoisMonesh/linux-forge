# [Change Request] Kafka Broker Config: identity (kafka)

Production change ticket **CR-4542** requires bringing **`Kafka Broker Config: identity (kafka)`** back into baseline compliance.

- **Target config:** `/etc/kafka/configs/identity.properties`
- **Required state:** Must enforce **`log.retention.hours=168`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/kafka/configs/identity.properties` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
