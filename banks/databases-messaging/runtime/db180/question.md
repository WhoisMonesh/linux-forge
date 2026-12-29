# [Compliance Audit Finding] RabbitMQ Config: flags (rabbitmq)

Internal security & reliability review raised finding **AUD-4178** for **RabbitMQ Config: flags (rabbitmq)**.

- **Evidence path:** `/etc/rabbitmq/conf.d/flags.conf`
- **Control requirement:** Configuration must explicitly enforce **`listeners.tcp.default = 5672`**.

**Acceptance Criteria:**
- Audit `/etc/rabbitmq/conf.d/flags.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
