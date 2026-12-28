#!/usr/bin/env bash
mkdir -p /opt/terraform/vars
cat <<'EOF' > /opt/terraform/vars/domain_name.tf
# Terraform production configuration (terraform-variable-domain-na / t047)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t047"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t047"
    env        = var.environment
  }
}

LEGACY_DRIFT_T047 {
  type    = string
  default = "app.example.com"
}
EOF
