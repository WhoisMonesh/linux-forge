#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/grafana_amg
cat <<'EOF' > /opt/terraform/modules/grafana_amg/main.tf
# Terraform production configuration (terraform-module-call-grafan / t086)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t086"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t086"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/grafana_amg"
  env    = var.environment
}
EOF
