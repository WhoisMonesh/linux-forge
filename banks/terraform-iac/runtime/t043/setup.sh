#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/db_allocated_gb.tf
# Terraform production configuration (terraform-variable-db-alloca / t043)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t043"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t043"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = number
  default = 50
}
EOF
