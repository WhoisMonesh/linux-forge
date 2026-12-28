#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/ecr_repo
cat <<'EOF' > /opt/terraform/modules/ecr_repo/main.tf
# Terraform production configuration (terraform-module-call-ecr-re / t069)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t069"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t069"
    env        = var.environment
  }
}

LEGACY_DRIFT_T069 {
  source = "./modules/ecr_repo"
  env    = var.environment
}
EOF
