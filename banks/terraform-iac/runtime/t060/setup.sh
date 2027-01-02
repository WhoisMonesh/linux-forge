#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/spot_enabled.tf
# Terraform production configuration (terraform-variable-spot-enab / t060)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t060"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t060"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = bool
  default = false
}
EOF
