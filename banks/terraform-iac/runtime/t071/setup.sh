#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/vpn_gateway
cat <<'EOF' > /opt/terraform/modules/vpn_gateway/main.tf
# Terraform production configuration (terraform-module-call-vpn-ga / t071)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t071"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t071"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/vpn_gateway"
  env    = var.environment
}
EOF
