# [On-Call Handoff] RabbitMQ Config: booking (rabbitmq)

Previous on-call escalated **RabbitMQ Config: booking (rabbitmq)** (`DB160`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/rabbitmq/conf.d/booking.conf`
- **Goal:** Ensure **`listeners.tcp.default = 5672`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/rabbitmq/conf.d/booking.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
