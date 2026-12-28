Inspect `/opt/terraform/security/sg_kafka_priv.tf` first to locate the drifted setting. Update the line so it enforces `from_port = 9092` without deleting the rest of the file.
