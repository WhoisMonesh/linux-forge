# [Compliance Audit Finding] Kafka Broker Config: billing (kafka)

Internal security & reliability review raised finding **AUD-7668** for **Kafka Broker Config: billing (kafka)**.

- **Evidence path:** `/etc/kafka/configs/billing.properties`
- **Control requirement:** Configuration must explicitly enforce **`log.retention.hours=168`**.

**Acceptance Criteria:**
- Audit `/etc/kafka/configs/billing.properties`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
