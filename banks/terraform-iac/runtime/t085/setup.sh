#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/prometheus_amp
cat <<'EOF' > /opt/terraform/modules/prometheus_amp/main.tf
# Terraform production configuration (terraform-module-call-promet / t085)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t085"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t085"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/prometheus_amp"
  env    = var.environment
}
EOF
