#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/enable_https.tf
# Terraform production configuration (terraform-variable-enable-ht / t041)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t041"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t041"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = bool
  default = true
}
EOF
