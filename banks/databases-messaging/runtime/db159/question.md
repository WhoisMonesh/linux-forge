# [Compliance Audit Finding] RabbitMQ Config: blog (rabbitmq)

Internal security & reliability review raised finding **AUD-6562** for **RabbitMQ Config: blog (rabbitmq)**.

- **Evidence path:** `/etc/rabbitmq/conf.d/blog.conf`
- **Control requirement:** Configuration must explicitly enforce **`listeners.tcp.default = 5672`**.

**Acceptance Criteria:**
- Audit `/etc/rabbitmq/conf.d/blog.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
