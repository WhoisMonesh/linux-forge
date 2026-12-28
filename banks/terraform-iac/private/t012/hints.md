Inspect `/opt/terraform/resources/aws_s3_bucket_logs.tf` first to locate the drifted setting. Update the line so it enforces `resource "aws_s3_bucket" "logs"` without deleting the rest of the file.
