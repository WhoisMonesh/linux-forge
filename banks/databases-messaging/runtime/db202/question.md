# Kafka Broker Config: admin (kafka)

Configuration drift was detected during routine verification for **`Kafka Broker Config: admin (kafka)`**. A full configuration file is already staged at **`/etc/kafka/configs/admin.properties`**.

**Requirements:**
- Inspect the existing configuration in `/etc/kafka/configs/admin.properties` and remediate the misconfigured/drifted setting so that it enforces **`log.retention.hours=168`**.
- Preserve the rest of the existing file structure and verify the change before grading.
