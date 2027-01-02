#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/log_retention_days.tf
# Terraform production configuration (terraform-variable-log-reten / t046)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t046"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t046"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = number
  default = 30
}
EOF
