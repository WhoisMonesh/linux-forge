Inspect `/opt/terraform/vars/kms_rotation.tf` first to locate the drifted setting. Update the line so it enforces `variable "kms_rotation"` without deleting the rest of the file.
