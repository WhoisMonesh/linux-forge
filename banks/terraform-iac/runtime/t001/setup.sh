#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_vpc_main.tf
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# Terraform production configuration (terraform-resource-aws-vpc-m / t001)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t001"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t001"
    env        = var.environment
  }
}

resource "aws_vpc" "deprecated_old" {
  cidr_block = "10.0.0.0/16"
}
EOF
