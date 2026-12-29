# [SEV-2 Alert] RabbitMQ Config: gateway (rabbitmq)

Automated health checks flagged **RabbitMQ Config: gateway (rabbitmq)** (`DB184`) after a routine config audit.

- **Affected file:** `/etc/rabbitmq/conf.d/gateway.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`listeners.tcp.default = 5672`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/rabbitmq/conf.d/gateway.conf` and remediate the faulty directive so **`listeners.tcp.default = 5672`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
