#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/bastion
cat <<'EOF' > /opt/terraform/modules/bastion/main.tf
# Terraform production configuration (terraform-module-call-bastio / t070)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t070"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t070"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/bastion"
  env    = var.environment
}
EOF
