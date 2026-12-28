#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/iam_role
cat <<'EOF' > /opt/terraform/modules/iam_role/main.tf
# Terraform production configuration (terraform-module-call-iam-ro / t067)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t067"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t067"
    env        = var.environment
  }
}

LEGACY_DRIFT_T067 {
  source = "./modules/iam_role"
  env    = var.environment
}
EOF
