Inspect `/opt/terraform/security/sg_app_8080.tf` first to locate the drifted setting. Update the line so it enforces `from_port = 8080` without deleting the rest of the file.
