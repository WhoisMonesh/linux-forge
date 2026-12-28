Inspect `/opt/terraform/security/sg_minio_9000.tf` first to locate the drifted setting. Update the line so it enforces `from_port = 9000` without deleting the rest of the file.
