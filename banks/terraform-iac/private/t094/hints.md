Inspect `/opt/terraform/security/sg_redis_priv.tf` first to locate the drifted setting. Update the line so it enforces `from_port = 6379` without deleting the rest of the file.
