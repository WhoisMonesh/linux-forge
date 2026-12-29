#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_autoscaling_group_web.tf
# Terraform production configuration (terraform-resource-aws-autos / t025)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t025"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t025"
    env        = var.environment
  }
}

resource "aws_autoscaling_group" "deprecated_old" {
  min_size = 2
}
EOF
