#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/aws_region.tf
# Terraform production configuration (terraform-variable-aws-regio / t034)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t034"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t034"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = string
  default = "ap-south-1"
}
EOF
