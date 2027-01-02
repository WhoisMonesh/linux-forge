#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/argocd_addon
cat <<'EOF' > /opt/terraform/modules/argocd_addon/main.tf
# Terraform production configuration (terraform-module-call-argocd / t088)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t088"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t088"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/argocd_addon"
  env    = var.environment
}
EOF
