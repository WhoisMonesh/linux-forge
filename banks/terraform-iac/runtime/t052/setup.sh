#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/replica_count.tf
# Terraform production configuration (terraform-variable-replica-c / t052)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t052"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t052"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = number
  default = 3
}
EOF
