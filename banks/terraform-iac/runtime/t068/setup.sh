#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/kms_key
cat <<'EOF' > /opt/terraform/modules/kms_key/main.tf
# Terraform production configuration (terraform-module-call-kms-ke / t068)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t068"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t068"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/kms_key"
  env    = var.environment
}
EOF
