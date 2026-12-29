#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_lb_target_group_api.tf
# Terraform production configuration (terraform-resource-aws-lb-ta / t018)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t018"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t018"
    env        = var.environment
  }
}

resource "aws_lb_target_group" "deprecated_old" {
  port = 8080
}
EOF
