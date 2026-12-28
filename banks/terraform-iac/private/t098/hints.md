Inspect `/opt/terraform/security/sg_grafana_ui.tf` first to locate the drifted setting. Update the line so it enforces `from_port = 3000` without deleting the rest of the file.
