#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/environment.tf
# Terraform production configuration (terraform-variable-environme / t036)
terraform {
  required_version = ">= 1.7.0"
}

variable "legacy_region_var" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t036"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t036"
    env        = var.environment
  }
}

variable "environment" {
  type    = string
  default = "prod"
}
EOF
