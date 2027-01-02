#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/cost_center.tf
# Terraform production configuration (terraform-variable-cost-cent / t049)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t049"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t049"
    env        = var.environment
  }
}

variable "legacy_region_var" {
  type    = string
  default = "eng-core"
}
EOF
