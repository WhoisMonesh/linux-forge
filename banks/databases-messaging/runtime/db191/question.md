# [Post-Deploy Regression] RabbitMQ Config: images (rabbitmq)

Following the latest release window, canary verification caught a regression on **RabbitMQ Config: images (rabbitmq)** (`DB191`).

- **Host / File:** `/etc/rabbitmq/conf.d/images.conf`
- **Expected baseline:** **`listeners.tcp.default = 5672`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/rabbitmq/conf.d/images.conf` without replacing the entire file with a stub.
- Restore **`listeners.tcp.default = 5672`** and confirm the configuration parses cleanly.
