# [Compliance Audit Finding] Kafka Broker Config: crm (kafka)

Internal security & reliability review raised finding **AUD-5472** for **Kafka Broker Config: crm (kafka)**.

- **Evidence path:** `/etc/kafka/configs/crm.properties`
- **Control requirement:** Configuration must explicitly enforce **`log.retention.hours=168`**.

**Acceptance Criteria:**
- Audit `/etc/kafka/configs/crm.properties`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
