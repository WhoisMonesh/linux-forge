# RabbitMQ Config: audit (rabbitmq)

Compliance scan reported a policy violation on **`RabbitMQ Config: audit (rabbitmq)`**. A full configuration file is already staged at **`/etc/rabbitmq/conf.d/audit.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/rabbitmq/conf.d/audit.conf` and remediate the misconfigured/drifted setting so that it enforces **`listeners.tcp.default = 5672`**.
- Preserve the rest of the existing file structure and verify the change before grading.
