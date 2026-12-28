Inspect `/opt/terraform/vars/alb_idle_timeout.tf` first to locate the drifted setting. Update the line so it enforces `variable "alb_idle_timeout"` without deleting the rest of the file.
