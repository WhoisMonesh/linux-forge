# [Post-Deploy Regression] RabbitMQ Config: legal (rabbitmq)

Following the latest release window, canary verification caught a regression on **RabbitMQ Config: legal (rabbitmq)** (`DB198`).

- **Host / File:** `/etc/rabbitmq/conf.d/legal.conf`
- **Expected baseline:** **`listeners.tcp.default = 5672`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/rabbitmq/conf.d/legal.conf` without replacing the entire file with a stub.
- Restore **`listeners.tcp.default = 5672`** and confirm the configuration parses cleanly.
