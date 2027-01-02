#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/sqs_queue
cat <<'EOF' > /opt/terraform/modules/sqs_queue/main.tf
# Terraform production configuration (terraform-module-call-sqs-qu / t077)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t077"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t077"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/sqs_queue"
  env    = var.environment
}
EOF
