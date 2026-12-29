# [Compliance Audit Finding] Kafka Broker Config: helpdesk (kafka)

Internal security & reliability review raised finding **AUD-3966** for **Kafka Broker Config: helpdesk (kafka)**.

- **Evidence path:** `/etc/kafka/configs/helpdesk.properties`
- **Control requirement:** Configuration must explicitly enforce **`log.retention.hours=168`**.

**Acceptance Criteria:**
- Audit `/etc/kafka/configs/helpdesk.properties`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
