#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/db_engine_version.tf
# Terraform production configuration (terraform-variable-db-engine / t042)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t042"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t042"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = string
  default = "16.3"
}
EOF
