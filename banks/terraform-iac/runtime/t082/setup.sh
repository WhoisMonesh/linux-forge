#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/opensearch
cat <<'EOF' > /opt/terraform/modules/opensearch/main.tf
# Terraform production configuration (terraform-module-call-opense / t082)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t082"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t082"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/opensearch"
  env    = var.environment
}
EOF
