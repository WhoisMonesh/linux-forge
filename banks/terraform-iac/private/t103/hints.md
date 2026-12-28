Inspect `/opt/terraform/security/sg_grpc_50051.tf` first to locate the drifted setting. Update the line so it enforces `from_port = 50051` without deleting the rest of the file.
