# [Compliance Audit Finding] Kafka Broker Config: export (kafka)

Internal security & reliability review raised finding **AUD-1737** for **Kafka Broker Config: export (kafka)**.

- **Evidence path:** `/etc/kafka/configs/export.properties`
- **Control requirement:** Configuration must explicitly enforce **`log.retention.hours=168`**.

**Acceptance Criteria:**
- Audit `/etc/kafka/configs/export.properties`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
