# [On-Call Handoff] Kafka Broker Config: cart (kafka)

Previous on-call escalated **Kafka Broker Config: cart (kafka)** (`DB211`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/kafka/configs/cart.properties`
- **Goal:** Ensure **`log.retention.hours=168`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/kafka/configs/cart.properties` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
