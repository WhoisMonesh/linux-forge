#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/cloudfront
cat <<'EOF' > /opt/terraform/modules/cloudfront/main.tf
# Terraform production configuration (terraform-module-call-cloudf / t076)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t076"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t076"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/cloudfront"
  env    = var.environment
}
EOF
