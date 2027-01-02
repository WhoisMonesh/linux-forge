#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/backup_window.tf
# Terraform production configuration (terraform-variable-backup-wi / t053)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t053"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t053"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = string
  default = "02:00-03:00"
}
EOF
