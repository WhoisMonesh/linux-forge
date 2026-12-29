# [Change Request] RabbitMQ Config: ledger (rabbitmq)

Production change ticket **CR-8078** requires bringing **`RabbitMQ Config: ledger (rabbitmq)`** back into baseline compliance.

- **Target config:** `/etc/rabbitmq/conf.d/ledger.conf`
- **Required state:** Must enforce **`listeners.tcp.default = 5672`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/rabbitmq/conf.d/ledger.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
