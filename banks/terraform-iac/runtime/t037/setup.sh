#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/instance_type.tf
# Terraform production configuration (terraform-variable-instance- / t037)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t037"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t037"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = string
  default = "t3.medium"
}
EOF
