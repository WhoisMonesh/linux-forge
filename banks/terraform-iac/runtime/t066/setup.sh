#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/s3_bucket
cat <<'EOF' > /opt/terraform/modules/s3_bucket/main.tf
# Terraform production configuration (terraform-module-call-s3-buc / t066)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t066"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t066"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/s3_bucket"
  env    = var.environment
}
EOF
