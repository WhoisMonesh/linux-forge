#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/waf_enabled.tf
# Terraform production configuration (terraform-variable-waf-enabl / t058)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t058"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t058"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = bool
  default = true
}
EOF
