Inspect `/opt/terraform/resources/aws_lb_alb.tf` first to locate the drifted setting. Update the line so it enforces `resource "aws_lb" "alb"` without deleting the rest of the file.
