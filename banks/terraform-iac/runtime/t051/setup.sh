#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/app_port.tf
# Terraform production configuration (terraform-variable-app-port- / t051)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t051"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t051"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = number
  default = 8080
}
EOF
