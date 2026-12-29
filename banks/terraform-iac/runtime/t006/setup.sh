#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_route_table_pub_rt.tf
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# Terraform production configuration (terraform-resource-aws-route / t006)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t006"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t006"
    env        = var.environment
  }
}

resource "aws_route_table" "deprecated_old" {
  vpc_id = aws_vpc.main.id
}
EOF
