#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_cloudwatch_log_group_app.tf
# Terraform production configuration (terraform-resource-aws-cloud / t024)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t024"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t024"
    env        = var.environment
  }
}

resource "aws_cloudwatch_log_group" "deprecated_old" {
  name = "/app/prod"
}
EOF
