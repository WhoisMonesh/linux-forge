# [Change Request] RabbitMQ Config: auth (rabbitmq)

Production change ticket **CR-8954** requires bringing **`RabbitMQ Config: auth (rabbitmq)`** back into baseline compliance.

- **Target config:** `/etc/rabbitmq/conf.d/auth.conf`
- **Required state:** Must enforce **`listeners.tcp.default = 5672`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/rabbitmq/conf.d/auth.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
