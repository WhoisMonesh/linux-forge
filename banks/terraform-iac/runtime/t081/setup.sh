#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/dynamodb
cat <<'EOF' > /opt/terraform/modules/dynamodb/main.tf
# Terraform production configuration (terraform-module-call-dynamo / t081)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t081"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t081"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/dynamodb"
  env    = var.environment
}
EOF
