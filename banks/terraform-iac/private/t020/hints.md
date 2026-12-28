Inspect `/opt/terraform/resources/aws_kms_key_data.tf` first to locate the drifted setting. Update the line so it enforces `resource "aws_kms_key" "data"` without deleting the rest of the file.
