#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/max_nodes.tf
# Terraform production configuration (terraform-variable-max-nodes / t039)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t039"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t039"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = number
  default = 10
}
EOF
