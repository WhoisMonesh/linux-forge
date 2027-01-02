#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/route53_zone
cat <<'EOF' > /opt/terraform/modules/route53_zone/main.tf
# Terraform production configuration (terraform-module-call-route5 / t073)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t073"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t073"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/route53_zone"
  env    = var.environment
}
EOF
