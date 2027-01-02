#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/alb
cat <<'EOF' > /opt/terraform/modules/alb/main.tf
# Terraform production configuration (terraform-module-call-alb / t065)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t065"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t065"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/alb"
  env    = var.environment
}
EOF
