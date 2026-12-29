# [Compliance Audit Finding] Kafka Broker Config: assets (kafka)

Internal security & reliability review raised finding **AUD-1242** for **Kafka Broker Config: assets (kafka)**.

- **Evidence path:** `/etc/kafka/configs/assets.properties`
- **Control requirement:** Configuration must explicitly enforce **`log.retention.hours=168`**.

**Acceptance Criteria:**
- Audit `/etc/kafka/configs/assets.properties`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
