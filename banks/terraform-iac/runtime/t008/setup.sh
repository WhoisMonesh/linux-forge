#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_instance_bastion.tf
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# Terraform production configuration (terraform-resource-aws-insta / t008)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t008"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t008"
    env        = var.environment
  }
}

resource "aws_instance" "deprecated_old" {
  instance_type = "t3.micro"
}
EOF
