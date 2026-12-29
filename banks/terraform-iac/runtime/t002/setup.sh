#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_subnet_public_a.tf
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# Terraform production configuration (terraform-resource-aws-subne / t002)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t002"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t002"
    env        = var.environment
  }
}

resource "aws_subnet" "deprecated_old" {
  cidr_block = "10.0.1.0/24"
}
EOF
