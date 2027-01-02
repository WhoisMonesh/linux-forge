#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/multi_az.tf
# Terraform production configuration (terraform-variable-multi-az- / t054)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t054"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t054"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = bool
  default = true
}
EOF
