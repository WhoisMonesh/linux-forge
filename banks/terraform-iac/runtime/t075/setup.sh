#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/waf_acl
cat <<'EOF' > /opt/terraform/modules/waf_acl/main.tf
# Terraform production configuration (terraform-module-call-waf-ac / t075)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t075"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t075"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/waf_acl"
  env    = var.environment
}
EOF
