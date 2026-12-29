# [On-Call Handoff] RabbitMQ Config: forms (rabbitmq)

Previous on-call escalated **RabbitMQ Config: forms (rabbitmq)** (`DB181`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/rabbitmq/conf.d/forms.conf`
- **Goal:** Ensure **`listeners.tcp.default = 5672`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/rabbitmq/conf.d/forms.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
