# [Compliance Audit Finding] RabbitMQ Config: docs (rabbitmq)

Internal security & reliability review raised finding **AUD-7254** for **RabbitMQ Config: docs (rabbitmq)**.

- **Evidence path:** `/etc/rabbitmq/conf.d/docs.conf`
- **Control requirement:** Configuration must explicitly enforce **`listeners.tcp.default = 5672`**.

**Acceptance Criteria:**
- Audit `/etc/rabbitmq/conf.d/docs.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
