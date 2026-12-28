Inspect `/opt/terraform/security/sg_loki_push.tf` first to locate the drifted setting. Update the line so it enforces `from_port = 3100` without deleting the rest of the file.
