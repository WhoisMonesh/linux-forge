# [SEV-2 Alert] RabbitMQ Config: events (rabbitmq)

Automated health checks flagged **RabbitMQ Config: events (rabbitmq)** (`DB175`) after a routine config audit.

- **Affected file:** `/etc/rabbitmq/conf.d/events.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`listeners.tcp.default = 5672`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/rabbitmq/conf.d/events.conf` and remediate the faulty directive so **`listeners.tcp.default = 5672`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
