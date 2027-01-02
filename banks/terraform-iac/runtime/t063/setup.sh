#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/rds
cat <<'EOF' > /opt/terraform/modules/rds/main.tf
# Terraform production configuration (terraform-module-call-rds / t063)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t063"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t063"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/rds"
  env    = var.environment
}
EOF
