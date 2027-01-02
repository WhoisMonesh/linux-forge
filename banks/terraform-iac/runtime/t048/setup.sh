#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/owner_team.tf
# Terraform production configuration (terraform-variable-owner-tea / t048)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t048"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t048"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = string
  default = "platform"
}
EOF
