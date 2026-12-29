#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_launch_template_app.tf
# Terraform production configuration (terraform-resource-aws-launc / t026)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t026"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t026"
    env        = var.environment
  }
}

resource "aws_launch_template" "deprecated_old" {
  instance_type = "t3.small"
}
EOF
