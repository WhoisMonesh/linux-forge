Inspect `/opt/terraform/vars/vpc_cidr.tf` first to locate the drifted setting. Update the line so it enforces `variable "vpc_cidr"` without deleting the rest of the file.
