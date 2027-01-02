#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/min_nodes.tf
# Terraform production configuration (terraform-variable-min-nodes / t038)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t038"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t038"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = number
  default = 2
}
EOF
