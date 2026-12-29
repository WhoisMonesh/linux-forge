# [Staging Promotion Blocker] RabbitMQ Config: config (rabbitmq)

Release automation paused promotion for **RabbitMQ Config: config (rabbitmq)** (`DB167`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/rabbitmq/conf.d/config.conf`
- **Validation check:** Expects **`listeners.tcp.default = 5672`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/rabbitmq/conf.d/config.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
