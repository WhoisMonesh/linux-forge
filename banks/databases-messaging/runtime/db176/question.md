# [Post-Deploy Regression] RabbitMQ Config: export (rabbitmq)

Following the latest release window, canary verification caught a regression on **RabbitMQ Config: export (rabbitmq)** (`DB176`).

- **Host / File:** `/etc/rabbitmq/conf.d/export.conf`
- **Expected baseline:** **`listeners.tcp.default = 5672`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/rabbitmq/conf.d/export.conf` without replacing the entire file with a stub.
- Restore **`listeners.tcp.default = 5672`** and confirm the configuration parses cleanly.
