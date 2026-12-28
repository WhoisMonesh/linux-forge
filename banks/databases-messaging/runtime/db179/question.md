# RabbitMQ Config: finance (rabbitmq)

Configuration drift was detected during routine verification for **`RabbitMQ Config: finance (rabbitmq)`**. A full configuration file is already staged at **`/etc/rabbitmq/conf.d/finance.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/rabbitmq/conf.d/finance.conf` and remediate the misconfigured/drifted setting so that it enforces **`listeners.tcp.default = 5672`**.
- Preserve the rest of the existing file structure and verify the change before grading.
