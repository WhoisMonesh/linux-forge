#!/usr/bin/env bash
mkdir -p /opt/terraform/modules/sns_topic
cat <<'EOF' > /opt/terraform/modules/sns_topic/main.tf
# Terraform production configuration (terraform-module-call-sns-to / t078)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t078"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t078"
    env        = var.environment
  }
}

module "legacy_v1_module" {
  source = "./modules/sns_topic"
  env    = var.environment
}
EOF
