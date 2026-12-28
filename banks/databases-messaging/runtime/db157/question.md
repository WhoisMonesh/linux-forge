# RabbitMQ Config: auth (rabbitmq)

Configuration drift was detected during routine verification for **`RabbitMQ Config: auth (rabbitmq)`**. A full configuration file is already staged at **`/etc/rabbitmq/conf.d/auth.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/rabbitmq/conf.d/auth.conf` and remediate the misconfigured/drifted setting so that it enforces **`listeners.tcp.default = 5672`**.
- Preserve the rest of the existing file structure and verify the change before grading.
