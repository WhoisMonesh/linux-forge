Inspect `/opt/terraform/security/sg_dns_53.tf` first to locate the drifted setting. Update the line so it enforces `from_port = 53` without deleting the rest of the file.
