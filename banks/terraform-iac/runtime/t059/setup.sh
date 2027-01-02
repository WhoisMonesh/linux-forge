#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/dns_ttl.tf
# Terraform production configuration (terraform-variable-dns-ttl-n / t059)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t059"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t059"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = number
  default = 300
}
EOF
