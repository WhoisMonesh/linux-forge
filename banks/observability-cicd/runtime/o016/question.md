# [SEV-2 Alert] Prometheus Alert Rule: RabbitMQQueueBacklog

Automated health checks flagged **Prometheus Alert Rule: RabbitMQQueueBacklog** (`O016`) after a routine config audit.

- **Affected file:** `/opt/prometheus/alerts/RabbitMQQueueBacklog.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`alert: RabbitMQQueueBacklog`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/prometheus/alerts/RabbitMQQueueBacklog.yml` and remediate the faulty directive so **`alert: RabbitMQQueueBacklog`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
