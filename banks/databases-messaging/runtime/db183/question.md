# [Staging Promotion Blocker] RabbitMQ Config: fraud (rabbitmq)

Release automation paused promotion for **RabbitMQ Config: fraud (rabbitmq)** (`DB183`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/rabbitmq/conf.d/fraud.conf`
- **Validation check:** Expects **`listeners.tcp.default = 5672`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/rabbitmq/conf.d/fraud.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
