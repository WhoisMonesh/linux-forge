# [Compliance Audit Finding] Kafka Broker Config: fraud (kafka)

Internal security & reliability review raised finding **AUD-9372** for **Kafka Broker Config: fraud (kafka)**.

- **Evidence path:** `/etc/kafka/configs/fraud.properties`
- **Control requirement:** Configuration must explicitly enforce **`log.retention.hours=168`**.

**Acceptance Criteria:**
- Audit `/etc/kafka/configs/fraud.properties`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
