#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_route53_zone_corp.tf
# Terraform production configuration (terraform-resource-aws-route / t019)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t019"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t019"
    env        = var.environment
  }
}

resource "aws_route53_zone" "deprecated_old" {
  name = "corp.internal"
}
EOF
