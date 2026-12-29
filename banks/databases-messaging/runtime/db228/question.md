# [Compliance Audit Finding] Kafka Broker Config: files (kafka)

Internal security & reliability review raised finding **AUD-4240** for **Kafka Broker Config: files (kafka)**.

- **Evidence path:** `/etc/kafka/configs/files.properties`
- **Control requirement:** Configuration must explicitly enforce **`log.retention.hours=168`**.

**Acceptance Criteria:**
- Audit `/etc/kafka/configs/files.properties`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
