#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/nat_gateway
cat <<'EOF' > /opt/terraform/modules/nat_gateway/main.tf
# Terraform production configuration (terraform-module-call-nat-ga / t072)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t072"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t072"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/nat_gateway"
  env    = var.environment
}
EOF
