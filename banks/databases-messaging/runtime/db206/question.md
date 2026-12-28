# Kafka Broker Config: audit (kafka)

Compliance scan reported a policy violation on **`Kafka Broker Config: audit (kafka)`**. A full configuration file is already staged at **`/etc/kafka/configs/audit.properties`**.

**Requirements:**
- Inspect the existing configuration in `/etc/kafka/configs/audit.properties` and remediate the misconfigured/drifted setting so that it enforces **`log.retention.hours=168`**.
- Preserve the rest of the existing file structure and verify the change before grading.
