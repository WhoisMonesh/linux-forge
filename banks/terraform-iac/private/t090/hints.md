Inspect `/opt/terraform/security/sg_http_redirect.tf` first to locate the drifted setting. Update the line so it enforces `from_port = 80` without deleting the rest of the file.
