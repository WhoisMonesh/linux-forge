# [Change Request] RabbitMQ Config: forum (rabbitmq)

Production change ticket **CR-6096** requires bringing **`RabbitMQ Config: forum (rabbitmq)`** back into baseline compliance.

- **Target config:** `/etc/rabbitmq/conf.d/forum.conf`
- **Required state:** Must enforce **`listeners.tcp.default = 5672`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/rabbitmq/conf.d/forum.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
