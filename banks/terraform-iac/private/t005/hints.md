Inspect `/opt/terraform/resources/aws_nat_gateway_nat.tf` first to locate the drifted setting. Update the line so it enforces `resource "aws_nat_gateway" "nat"` without deleting the rest of the file.
