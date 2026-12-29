# [Staging Promotion Blocker] RabbitMQ Config: identity (rabbitmq)

Release automation paused promotion for **RabbitMQ Config: identity (rabbitmq)** (`DB190`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/rabbitmq/conf.d/identity.conf`
- **Validation check:** Expects **`listeners.tcp.default = 5672`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/rabbitmq/conf.d/identity.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
