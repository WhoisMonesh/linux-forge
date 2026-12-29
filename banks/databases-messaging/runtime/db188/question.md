# [Staging Promotion Blocker] RabbitMQ Config: helpdesk (rabbitmq)

Release automation paused promotion for **RabbitMQ Config: helpdesk (rabbitmq)** (`DB188`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/rabbitmq/conf.d/helpdesk.conf`
- **Validation check:** Expects **`listeners.tcp.default = 5672`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/rabbitmq/conf.d/helpdesk.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
