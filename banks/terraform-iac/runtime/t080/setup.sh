#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/api_gateway
cat <<'EOF' > /opt/terraform/modules/api_gateway/main.tf
# Terraform production configuration (terraform-module-call-api-ga / t080)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t080"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t080"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/api_gateway"
  env    = var.environment
}
EOF
