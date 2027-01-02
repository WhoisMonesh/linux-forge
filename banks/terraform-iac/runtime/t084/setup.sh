#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/cloudwatch
cat <<'EOF' > /opt/terraform/modules/cloudwatch/main.tf
# Terraform production configuration (terraform-module-call-cloudw / t084)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t084"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t084"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/cloudwatch"
  env    = var.environment
}
EOF
