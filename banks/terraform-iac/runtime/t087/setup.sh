#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/secrets_mgr
cat <<'EOF' > /opt/terraform/modules/secrets_mgr/main.tf
# Terraform production configuration (terraform-module-call-secret / t087)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t087"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t087"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/secrets_mgr"
  env    = var.environment
}
EOF
