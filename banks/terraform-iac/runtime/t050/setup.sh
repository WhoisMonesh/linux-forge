#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/ssh_cidr.tf
# Terraform production configuration (terraform-variable-ssh-cidr- / t050)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t050"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t050"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = string
  default = "10.0.0.0/8"
}
EOF
