Inspect `/opt/terraform/modules/kms_key/main.tf` first to locate the drifted setting. Update the line so it enforces `module "kms_key"` without deleting the rest of the file.
