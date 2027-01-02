#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/kms_rotation.tf
# Terraform production configuration (terraform-variable-kms-rotat / t055)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t055"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t055"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = bool
  default = true
}
EOF
