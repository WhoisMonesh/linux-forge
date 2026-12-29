# [Compliance Audit Finding] RabbitMQ Config: jobs (rabbitmq)

Internal security & reliability review raised finding **AUD-6788** for **RabbitMQ Config: jobs (rabbitmq)**.

- **Evidence path:** `/etc/rabbitmq/conf.d/jobs.conf`
- **Control requirement:** Configuration must explicitly enforce **`listeners.tcp.default = 5672`**.

**Acceptance Criteria:**
- Audit `/etc/rabbitmq/conf.d/jobs.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
