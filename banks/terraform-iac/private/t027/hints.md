Inspect `/opt/terraform/resources/aws_sqs_queue_jobs.tf` first to locate the drifted setting. Update the line so it enforces `resource "aws_sqs_queue" "jobs"` without deleting the rest of the file.
