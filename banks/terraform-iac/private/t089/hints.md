Inspect `/opt/terraform/security/sg_https_only.tf` first to locate the drifted setting. Update the line so it enforces `from_port = 443` without deleting the rest of the file.
