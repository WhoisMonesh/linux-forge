#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/redis
cat <<'EOF' > /opt/terraform/modules/redis/main.tf
# Terraform production configuration (terraform-module-call-redis / t064)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t064"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t064"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/redis"
  env    = var.environment
}
EOF
