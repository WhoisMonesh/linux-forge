# [SEV-1] Kafka Broker Advertised Listener + Retention + Heap

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Primary Node `{{.node}}`

External producers hang because Kafka advertises `localhost` and drops logs after 1 hour.

**Scope & Acceptance Criteria:**
1. Update `/opt/kafka/config/server.properties` so `advertised.listeners=PLAINTEXT://kafka.corp.internal:9092` and `log.retention.hours=168`.
