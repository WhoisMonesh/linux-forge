#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/acm_cert
cat <<'EOF' > /opt/terraform/modules/acm_cert/main.tf
# Terraform production configuration (terraform-module-call-acm-ce / t074)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t074"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t074"
    env        = var.environment
  }
}

LEGACY_DRIFT_T074 {
  source = "./modules/acm_cert"
  env    = var.environment
}
EOF
