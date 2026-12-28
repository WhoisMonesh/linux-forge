Inspect `/opt/terraform/security/sg_eks_api.tf` first to locate the drifted setting. Update the line so it enforces `from_port = 6443` without deleting the rest of the file.
