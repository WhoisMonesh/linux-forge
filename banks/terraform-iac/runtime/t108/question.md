# [Compliance Audit Finding] TF Security Group: RabbitMQ AMQP SG

Internal security & reliability review raised finding **AUD-1243** for **TF Security Group: RabbitMQ AMQP SG**.

- **Evidence path:** `/opt/terraform/security/sg_rabbit_5672.tf`
- **Control requirement:** Configuration must explicitly enforce **`from_port = 5672`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/security/sg_rabbit_5672.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
