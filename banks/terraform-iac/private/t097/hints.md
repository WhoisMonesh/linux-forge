Inspect `/opt/terraform/security/sg_prom_scrape.tf` first to locate the drifted setting. Update the line so it enforces `from_port = 9090` without deleting the rest of the file.
