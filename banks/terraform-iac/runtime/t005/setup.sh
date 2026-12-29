#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_nat_gateway_nat.tf
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# Terraform production configuration (terraform-resource-aws-nat-g / t005)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t005"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t005"
    env        = var.environment
  }
}

resource "aws_nat_gateway" "deprecated_old" {
  allocation_id = aws_eip.nat.id
}
EOF
