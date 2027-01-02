#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/alb_idle_timeout.tf
# Terraform production configuration (terraform-variable-alb-idle- / t057)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t057"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t057"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = number
  default = 60
}
EOF
