#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/vpc
cat <<'EOF' > /opt/terraform/modules/vpc/main.tf
# Terraform production configuration (terraform-module-call-vpc / t061)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t061"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t061"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/vpc"
  env    = var.environment
}
EOF
