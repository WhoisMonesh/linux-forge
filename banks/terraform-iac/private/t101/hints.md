Inspect `/opt/terraform/security/sg_consul_mesh.tf` first to locate the drifted setting. Update the line so it enforces `from_port = 8500` without deleting the rest of the file.
