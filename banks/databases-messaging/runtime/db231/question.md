# [Change Request] Kafka Broker Config: forms (kafka)

Production change ticket **CR-2079** requires bringing **`Kafka Broker Config: forms (kafka)`** back into baseline compliance.

- **Target config:** `/etc/kafka/configs/forms.properties`
- **Required state:** Must enforce **`log.retention.hours=168`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/kafka/configs/forms.properties` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
