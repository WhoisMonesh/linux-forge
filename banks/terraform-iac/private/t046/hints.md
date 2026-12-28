Inspect `/opt/terraform/vars/log_retention_days.tf` first to locate the drifted setting. Update the line so it enforces `variable "log_retention_days"` without deleting the rest of the file.
