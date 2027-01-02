#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/lambda_fn
cat <<'EOF' > /opt/terraform/modules/lambda_fn/main.tf
# Terraform production configuration (terraform-module-call-lambda / t079)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t079"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t079"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/lambda_fn"
  env    = var.environment
}
EOF
