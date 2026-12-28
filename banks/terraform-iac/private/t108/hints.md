Inspect `/opt/terraform/security/sg_rabbit_5672.tf` first to locate the drifted setting. Update the line so it enforces `from_port = 5672` without deleting the rest of the file.
