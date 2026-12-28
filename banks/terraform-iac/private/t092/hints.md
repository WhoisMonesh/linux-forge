Inspect `/opt/terraform/security/sg_postgres_priv.tf` first to locate the drifted setting. Update the line so it enforces `from_port = 5432` without deleting the rest of the file.
