# [Change Request] Kafka Broker Config: ledger (kafka)

Production change ticket **CR-8829** requires bringing **`Kafka Broker Config: ledger (kafka)`** back into baseline compliance.

- **Target config:** `/etc/kafka/configs/ledger.properties`
- **Required state:** Must enforce **`log.retention.hours=168`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/kafka/configs/ledger.properties` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
