# [Change Request] RabbitMQ Config: graphql (rabbitmq)

Production change ticket **CR-1072** requires bringing **`RabbitMQ Config: graphql (rabbitmq)`** back into baseline compliance.

- **Target config:** `/etc/rabbitmq/conf.d/graphql.conf`
- **Required state:** Must enforce **`listeners.tcp.default = 5672`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/rabbitmq/conf.d/graphql.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
