# [Change Request] RabbitMQ Config: inventory (rabbitmq)

Production change ticket **CR-7346** requires bringing **`RabbitMQ Config: inventory (rabbitmq)`** back into baseline compliance.

- **Target config:** `/etc/rabbitmq/conf.d/inventory.conf`
- **Required state:** Must enforce **`listeners.tcp.default = 5672`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/rabbitmq/conf.d/inventory.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
