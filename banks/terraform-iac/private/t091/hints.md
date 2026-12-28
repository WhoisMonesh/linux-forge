Inspect `/opt/terraform/security/sg_ssh_bastion.tf` first to locate the drifted setting. Update the line so it enforces `from_port = 22` without deleting the rest of the file.
