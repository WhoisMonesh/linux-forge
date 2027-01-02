#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/kafka_msk
cat <<'EOF' > /opt/terraform/modules/kafka_msk/main.tf
# Terraform production configuration (terraform-module-call-kafka- / t083)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t083"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t083"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/kafka_msk"
  env    = var.environment
}
EOF
