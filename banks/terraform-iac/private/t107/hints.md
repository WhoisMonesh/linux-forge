Inspect `/opt/terraform/security/sg_elastic_9200.tf` first to locate the drifted setting. Update the line so it enforces `from_port = 9200` without deleting the rest of the file.
