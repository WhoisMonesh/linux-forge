#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/redis_node_type.tf
# Terraform production configuration (terraform-variable-redis-nod / t044)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t044"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t044"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = string
  default = "cache.t4g.small"
}
EOF
