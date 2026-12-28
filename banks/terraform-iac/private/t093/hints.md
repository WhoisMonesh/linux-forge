Inspect `/opt/terraform/security/sg_mysql_priv.tf` first to locate the drifted setting. Update the line so it enforces `from_port = 3306` without deleting the rest of the file.
