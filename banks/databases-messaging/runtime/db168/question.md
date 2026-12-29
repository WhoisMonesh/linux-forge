# [Compliance Audit Finding] RabbitMQ Config: crm (rabbitmq)

Internal security & reliability review raised finding **AUD-8891** for **RabbitMQ Config: crm (rabbitmq)**.

- **Evidence path:** `/etc/rabbitmq/conf.d/crm.conf`
- **Control requirement:** Configuration must explicitly enforce **`listeners.tcp.default = 5672`**.

**Acceptance Criteria:**
- Audit `/etc/rabbitmq/conf.d/crm.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
